import type { Config } from 'tailwindcss';
import base from '../tailwind.config';

/**
 * Config exclusiva da apresentação estática em docs/.
 * Reutiliza todos os tokens/plugins do app e adiciona o HTML ao content scan.
 */
const config: Config = {
  ...base,
  content: ['./docs/apresentacao.html'],
};

export default config;
