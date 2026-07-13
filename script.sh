#!/bin/bash

# Script d'initialisation de l'arborescence MediChain Africa
# À exécuter à la racine de votre dossier de projet

echo "🚀 Initialisation du boilerplate MediChain Africa..."

# 1. Création des répertoires du projet mobile
mkdir -p medichain-mobile/android
mkdir -p medichain-mobile/ios
mkdir -p medichain-mobile/src/db/models
mkdir -p medichain-mobile/src/sync
mkdir -p medichain-mobile/src/crypto
mkdir -p medichain-mobile/src/ai/models
mkdir -p medichain-mobile/src/ai/inference
mkdir -p medichain-mobile/src/ai/nnapi
mkdir -p medichain-mobile/src/features/patient
mkdir -p medichain-mobile/src/features/consultation
mkdir -p medichain-mobile/src/features/diagnostic
mkdir -p medichain-mobile/src/features/auth
mkdir -p medichain-mobile/src/navigation
mkdir -p medichain-mobile/src/shared/components
mkdir -p medichain-mobile/src/shared/hooks
mkdir -p medichain-mobile/src/shared/utils

# 2. Création des répertoires du cœur partagé (shared-core)
mkdir -p shared-core/fhir
mkdir -p shared-core/crypto
mkdir -p shared-core/sync

echo "📁 Répertoires créés avec succès."

# 3. Création des fichiers sources vides et d'initialisation pour le Mobile
touch medichain-mobile/src/db/schema.ts
touch medichain-mobile/src/db/migrations.ts
touch medichain-mobile/src/db/index.ts
touch medichain-mobile/src/db/models/Patient.ts
touch medichain-mobile/src/db/models/Encounter.ts
touch medichain-mobile/src/db/models/Observation.ts
touch medichain-mobile/src/db/models/Condition.ts

touch medichain-mobile/src/sync/syncEngine.ts
touch medichain-mobile/src/sync/merkleTree.ts
touch medichain-mobile/src/sync/conflictResolver.ts
touch medichain-mobile/src/sync/networkDetector.ts

touch medichain-mobile/src/crypto/keyManager.ts
touch medichain-mobile/src/crypto/recordEncryption.ts
touch medichain-mobile/src/crypto/qrIdentity.ts
touch medichain-mobile/src/crypto/merkleHash.ts

touch medichain-mobile/src/ai/inference/visionInference.ts
touch medichain-mobile/src/ai/inference/speechToText.ts
touch medichain-mobile/src/ai/nnapi/accelerator.ts

touch medichain-mobile/src/shared/utils/imageResizer.ts
touch medichain-mobile/src/App.tsx
touch medichain-mobile/watermelon.config.js

# 4. Création des fichiers pour le cœur partagé
touch shared-core/fhir/types.ts
touch shared-core/fhir/validators.ts
touch shared-core/crypto/index.ts
touch shared-core/sync/crdt.ts

echo "📄 Fichiers sources créés."

# 5. Injection du contenu par défaut dans les fichiers clés pour guider l'IA
echo "// Schéma de base WatermelonDB respectant le standard HL7 FHIR" >medichain-mobile/src/db/schema.ts
echo "// Logique d'exécution locale des modèles ONNX et TFLite (Edge AI)" >medichain-mobile/src/ai/inference/visionInference.ts
echo "// Moteur de synchronisation basé sur les deltas des arbres de Merkle" >medichain-mobile/src/sync/syncEngine.ts
echo "// Chiffrement de bout en bout (E2EE) avec clés Curve25519 et AES-GCM-256" >medichain-mobile/src/crypto/recordEncryption.ts
echo "// Types et structures agnostiques HL7 FHIR" >shared-core/fhir/types.ts

# 6. Génération d'un package.json racine pour l'architecture monorepo (Yarn Workspaces / NPM)
cat <<'EOF' >package.json
{
  "name": "medichain-africa",
  "version": "1.0.0",
  "private": true,
  "workspaces": [
    "medichain-mobile",
    "shared-core"
  ],
  "scripts": {
    "mobile": "yarn workspace medichain-mobile",
    "core": "yarn workspace shared-core"
  }
}
EOF

# 7. Génération du tsconfig.json racine pour la résolution des chemins du module partagé
cat <<'EOF' >tsconfig.json
{
  "compilerOptions": {
    "target": "esnext",
    "module": "commonjs",
    "strict": true,
    "baseUrl": ".",
    "paths": {
      "@medichain/shared-core": ["shared-core/index.ts"],
      "@medichain/shared-core/*": ["shared-core/*"]
    },
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true
  }
}
EOF

# 8. Un petit fichier .gitignore pour éviter de commit les fichiers lourds d'IA par erreur
cat <<'EOF' >.gitignore
node_modules/
.expo/
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Ne pas inclure les modèles d'IA compilés dans le dépôt Git
medichain-mobile/src/ai/models/*.onnx
medichain-mobile/src/ai/models/*.tflite

# Fichiers de builds natifs
medichain-mobile/android/.gradle
medichain-mobile/android/build
medichain-mobile/ios/build
EOF

echo "🎯 Terminé ! L'arborescence de MediChain Africa est prête."
echo "💡 Conseil : Vous pouvez maintenant ouvrir ce dossier dans VS Code et exécuter la commande de ton prompt avec ton IA."
