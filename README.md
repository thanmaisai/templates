# 🚀 Template Repository

This repository holds **seed projects / starter templates** for quickly bootstrapping modern web and iOS apps.  
It serves as a **quick start kit** containing ready-to-use setups for projects.

## 📂 Repository Structure

```
Template/
├── React-tailwind-18-template/   # React 18 + Tailwind CSS boilerplate
├── Angular-tailwind-17-template/ # Angular 17 + Tailwind CSS boilerplate
└── iOS-SwiftUI-template/         # Plain SwiftUI iOS app (XcodeGen, tests, rename script)
```

## ⚡ Getting Started

### 1. Clone this repository
```bash
git clone https://github.com/thanmaisai/Template.git
cd Template
```

### 2. Run the React template
```bash
cd React-tailwind-18-template
npm install
npm start
```
- Starts the React app at http://localhost:3000/

### 3. Run the Angular template
```bash
cd Angular-tailwind-17-template
npm install -g @angular/cli   # if Angular CLI is not installed
npm install
ng serve
```
- Starts the Angular app at http://localhost:4200/

### 4. Run the iOS template
```bash
cd iOS-SwiftUI-template
brew install xcodegen
./setup.sh MyApp com.yourname
open MyApp.xcodeproj
```
- See [iOS-SwiftUI-template/README.md](iOS-SwiftUI-template/README.md)

## 📌 Notes
- Each template is fully independent – install dependencies inside its own folder.
- You can copy either subfolder into a new project to jumpstart development.
