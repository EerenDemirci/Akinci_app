#!/usr/bin/env node

const fs = require('fs');
const path = require('path');
const readline = require('readline');

class LocalizationManager {
  constructor() {
    this.assetsPath = path.join(process.cwd(), 'assets', 'translations');
    this.generatorPath = path.join(process.cwd(), 'lib', 'gen', 'easy_localization_generator.dart');
    
    this.rl = readline.createInterface({
      input: process.stdin,
      output: process.stdout
    });
  }

  question(query) {
    return new Promise((resolve) => {
      this.rl.question(query, resolve);
    });
  }

  async getInput() {
    console.log('\n🌍 Localization Entry Creator\n');
    
    const key = await this.question('📝 Değişken ismi (örn: loginButton): ');
    const turkish = await this.question('🇹🇷 Türkçe metin: ');
    const english = await this.question('🇺🇸 İngilizce metin: ');

    return { key, turkish, english };
  }

  async confirmEntry(entry) {
    console.log('\n📋 Girilen Bilgiler:');
    console.log(`   Değişken: ${entry.key}`);
    console.log(`   Türkçe: ${entry.turkish}`);
    console.log(`   İngilizce: ${entry.english}`);
    
    const confirm = await this.question('\n✅ Bu bilgiler doğru mu? (y/n): ');
    return confirm.toLowerCase() === 'y' || confirm.toLowerCase() === 'yes';
  }

  readJsonFile(filePath) {
    try {
      const content = fs.readFileSync(filePath, 'utf8');
      return JSON.parse(content);
    } catch (error) {
      console.error(`❌ Dosya okunamadı: ${filePath}`);
      return {};
    }
  }

  writeJsonFile(filePath, data) {
    try {
      const jsonString = JSON.stringify(data, null, 2);
      fs.writeFileSync(filePath, jsonString, 'utf8');
      console.log(`✅ ${path.basename(filePath)} güncellendi`);
    } catch (error) {
      console.error(`❌ Dosya yazılamadı: ${filePath}`);
    }
  }

  updateJsonFiles(entry) {
    // Update Turkish JSON
    const trPath = path.join(this.assetsPath, 'tr.json');
    const trData = this.readJsonFile(trPath);
    trData[entry.key] = entry.turkish;
    this.writeJsonFile(trPath, trData);

    // Update English JSON
    const enPath = path.join(this.assetsPath, 'en.json');
    const enData = this.readJsonFile(enPath);
    enData[entry.key] = entry.english;
    this.writeJsonFile(enPath, enData);
  }

  updateGeneratorFile(entry) {
    try {
      let content = fs.readFileSync(this.generatorPath, 'utf8');
      
      // Find the last static const line and add new entry before the closing brace
      const lines = content.split('\n');
      let insertIndex = -1;
      
      // Find the last static const line
      for (let i = lines.length - 1; i >= 0; i--) {
        if (lines[i].trim().startsWith('static const ') && lines[i].includes('=')) {
          insertIndex = i + 1;
          break;
        }
      }
      
      if (insertIndex !== -1) {
        // Create camelCase variable name
        const camelCaseKey = this.toCamelCase(entry.key);
        const newLine = `  static const ${camelCaseKey} = '${entry.key}';`;
        
        lines.splice(insertIndex, 0, newLine);
        
        const updatedContent = lines.join('\n');
        fs.writeFileSync(this.generatorPath, updatedContent, 'utf8');
        console.log(`✅ ${path.basename(this.generatorPath)} güncellendi`);
      } else {
        console.error('❌ Generator dosyasında uygun yer bulunamadı');
      }
    } catch (error) {
      console.error(`❌ Generator dosyası güncellenemedi: ${error}`);
    }
  }

  toCamelCase(str) {
    return str.replace(/[^a-zA-Z0-9]+(.)/g, (_, chr) => chr.toUpperCase());
  }

  async askForAnother() {
    const answer = await this.question('\n🔄 Başka bir entry eklemek istiyor musunuz? (y/n): ');
    return answer.toLowerCase() === 'y' || answer.toLowerCase() === 'yes';
  }

  async run() {
    try {
      console.log('🚀 Localization Script Başlatıldı\n');
      
      do {
        const entry = await this.getInput();
        
        if (await this.confirmEntry(entry)) {
          console.log('\n📁 Dosyalar güncelleniyor...');
          
          this.updateJsonFiles(entry);
          this.updateGeneratorFile(entry);
          
          console.log('\n🎉 Localization entry başarıyla eklendi!');
        } else {
          console.log('\n❌ İşlem iptal edildi.');
        }
        
      } while (await this.askForAnother());
      
    } catch (error) {
      console.error('❌ Bir hata oluştu:', error);
    } finally {
      this.rl.close();
      console.log('\n👋 Script sonlandırıldı.');
    }
  }
}
//node lib/src/scripts/localization.js

// Script'i çalıştır
const manager = new LocalizationManager();
manager.run().catch(console.error); 