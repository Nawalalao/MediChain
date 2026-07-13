// types.ts
// Types partagés entre le mobile (React Native) et le web/desktop,
// vivant dans shared-core/sync/ selon la structure de dossiers du projet.

/** Une entrée locale telle que stockée dans WatermelonDB. */
export interface LocalRecord {
  id: string;                 // ID unique du dossier (ex: observation_uuid)
  tableName: string;          // "observations" | "conditions" | "encounters" | "patients"
  fields: Record<string, FieldValue>;
  updatedAt: number;           // epoch ms, horloge locale de l'appareil
  deviceId: string;            // appareil/praticien à l'origine de la dernière écriture
}

/** Une valeur de champ, avec métadonnées de version nécessaires à la
 * résolution de conflit fine (pas juste "la donnée").
 */
export interface FieldValue {
  value: unknown;
  updatedAt: number;
  deviceId: string;
}

/** Feuille du Merkle tree : identifiant + hash du contenu du record. */
export interface MerkleLeaf {
  id: string;
  hash: string;
}

/** Classification de criticité clinique d'un champ. Détermine la
 * stratégie de résolution de conflit (voir conflictResolver.ts).
 * C'est le point que je soulevais : LWW global est dangereux, donc
 * chaque champ est classé explicitement.
 */
export type FieldCriticality = "clinical" | "metadata";

export interface FieldCriticalityMap {
  [tableName: string]: {
    [fieldName: string]: FieldCriticality;
  };
}

/** Résultat de la fusion d'un champ en conflit. */
export interface FieldMergeResult {
  finalValue: unknown;
  requiresReview: boolean;
  history?: FieldValue[]; // conservé si le champ est clinique et divergent
}
