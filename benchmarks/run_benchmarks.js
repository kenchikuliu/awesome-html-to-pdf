const { execSync } = require('child_process');
const fs = require('fs');

const commands = [
  { name: 'md-to-pdf', cmd: 'npx md-to-pdf --config-file md-to-pdf-config.json simple.md' },
  { name: 'marp-cli', cmd: 'npx @marp-team/marp-cli simple.md -o simple-marp.pdf --pdf --allow-local-files' },
  { name: 'mdpdf', cmd: 'npx mdpdf simple.md' }
];

console.log("==== Starting Benchmarks ====\n");

for (const tool of commands) {
  console.log(`Running: ${tool.name}`);
  
  try {
    const start = performance.now();
    execSync(tool.cmd, { stdio: 'ignore' });
    const end = performance.now();
    
    console.log(`✅ Success! Time: ${(end - start).toFixed(2)} ms\n`);
  } catch (error) {
    console.log(`❌ Failed! (Exit Code: ${error.status || 'unknown'})\n`);
  }
}

console.log("Benchmarks complete.");
