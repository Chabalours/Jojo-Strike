// Fabrique l'application Windows, puis la liste des fichiers pour le désinstalleur
import {packager} from '@electron/packager';
import fs from 'node:fs';
import path from 'node:path';
const [d]=await packager({dir:'app',out:'resultat',platform:'win32',arch:'x64',overwrite:true,asar:true,icon:'icone.ico',name:'Jojo Strike',executableName:'Jojo Strike',appCopyright:'David et Claude, 2026',win32metadata:{CompanyName:'David',FileDescription:'Jojo Strike',ProductName:'Jojo Strike'}});
for(const f of fs.readdirSync(path.join(d,'locales')))if(!['fr.pak','en-US.pak'].includes(f))fs.rmSync(path.join(d,'locales',f));
const L=[],R=[];(function va(r){for(const e of fs.readdirSync(path.join(d,r),{withFileTypes:true})){const q=r?r+'\\'+e.name:e.name;if(e.isDirectory()){va(q.replaceAll('\\',path.sep));R.push(`RMDir "$INSTDIR\\${q}"`)}else L.push(`Delete "$INSTDIR\\${q}"`)}})('');
fs.writeFileSync('liste.nsh',[...L,...R].join('\n')+'\n');console.log(d,L.length,'fichiers');
