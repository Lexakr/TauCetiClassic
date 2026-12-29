/**
 * @file
 * @copyright 2020 Aleksej Komarov
 * @license MIT
 */

export const MAX_VISIBLE_MESSAGES = 2500;
export const MAX_PERSISTED_MESSAGES = 500;
export const MESSAGE_SAVE_INTERVAL = 60000;
export const MESSAGE_PRUNE_INTERVAL = 60000;
export const COMBINE_MAX_MESSAGES = 5;
export const COMBINE_MAX_TIME_WINDOW = 5000;
export const IMAGE_RETRY_DELAY = 250;
export const IMAGE_RETRY_LIMIT = 10;
export const IMAGE_RETRY_MESSAGE_AGE = 60000;

// Default message type
export const MESSAGE_TYPE_UNKNOWN = 'unknown';

// Internal message type
export const MESSAGE_TYPE_INTERNAL = 'internal';

// Must match the set of defines in code/__DEFINES/chat.dm
export const MESSAGE_TYPE_SYSTEM = 'system';
export const MESSAGE_TYPE_LOCALCHAT = 'localchat';
export const MESSAGE_TYPE_RADIO = 'radio';
export const MESSAGE_TYPE_INFO = 'info';
export const MESSAGE_TYPE_WARNING = 'warning';
export const MESSAGE_TYPE_DEADCHAT = 'deadchat';
export const MESSAGE_TYPE_OOC = 'ooc';
export const MESSAGE_TYPE_ADMINPM = 'adminpm';
export const MESSAGE_TYPE_COMBAT = 'combat';
export const MESSAGE_TYPE_ADMINCHAT = 'adminchat';
export const MESSAGE_TYPE_MODCHAT = 'modchat';
export const MESSAGE_TYPE_EVENTCHAT = 'eventchat';
export const MESSAGE_TYPE_ADMINLOG = 'adminlog';
export const MESSAGE_TYPE_ATTACKLOG = 'attacklog';
export const MESSAGE_TYPE_DEBUG = 'debug';

// Metadata for each message type
export const MESSAGE_TYPES = [
  // Always-on types
  {
    type: MESSAGE_TYPE_SYSTEM,
    name: 'Системные сообщения',
    description: 'Сообщения вашего клиента, всегда включены',
    selector: '.boldannounce',
    important: true,
  },
  // Basic types
  {
    type: MESSAGE_TYPE_LOCALCHAT,
    name: 'Локальный чат',
    description: 'Игровые локальные сообщения (речь, эмоции и т. д.)',
    selector: '.say, .emote',
  },
  {
    type: MESSAGE_TYPE_RADIO,
    name: 'Радио',
    description: 'Радиосообщения всех отделов',
    selector:
      '.alert, .syndradio, .voxradio, .centradio, .airadio, .entradio, .comradio, .secradio, .engradio, .medradio, .sciradio, .supradio, .srvradio, .expradio, .radio, .deptradio, .newscaster',
  },
  {
    type: MESSAGE_TYPE_INFO,
    name: 'Информация',
    description: 'Несрочные сообщения от игры и предметов',
    selector: '.notice:not(.pm), .adminnotice, .info, .sinister, .cult',
  },
  {
    type: MESSAGE_TYPE_WARNING,
    name: 'Предупреждения',
    description: 'Срочные сообщения от игры и предметов',
    selector: '.warning:not(.pm), .critical, .italics',
  },
  {
    type: MESSAGE_TYPE_DEADCHAT,
    name: 'Чат мёртвых',
    description: 'Весь чат мёртвых',
    selector: '.deadsay, .ghostalert',
  },
  {
    type: MESSAGE_TYPE_OOC,
    name: 'OOC',
    description: 'Поток общих OOC-сообщений',
    selector: '.ooc, .looc, .antagooc',
  },
  {
    type: MESSAGE_TYPE_ADMINPM,
    name: 'ЛС админов',
    description: 'Сообщения администраторам и от них (АХелп)',
    selector: '.pm, .adminhelp',
  },
  {
    type: MESSAGE_TYPE_COMBAT,
    name: 'Боевой лог',
    description: 'Урист МакПредатель бьёт вас ножом!',
    selector: '.danger, .userdanger',
  },
  {
    type: MESSAGE_TYPE_UNKNOWN,
    name: 'Прочее',
    description: 'Всё, что не удалось рассортировать, всегда включено',
  },
  // Admin stuff
  {
    type: MESSAGE_TYPE_ADMINCHAT,
    name: 'Админ-чат',
    description: 'ASAY-сообщения',
    selector: '.admin_channel, .adminsay',
    admin: true,
  },
  {
    type: MESSAGE_TYPE_MODCHAT,
    name: 'Чат модераторов',
    description: 'MSAY-сообщения',
    selector: '.mod_channel',
    admin: true,
  },
  {
    type: MESSAGE_TYPE_ADMINLOG,
    name: 'Админ-лог',
    description:
      'ADMIN LOG: Урист МакАдмин телепортируется по координатам X, Y, Z',
    selector: '.log_message',
    admin: true,
  },
  {
    type: MESSAGE_TYPE_ATTACKLOG,
    name: 'Лог атак',
    description: 'Урист МакПредатель стреляет в Джона Доу',
    admin: true,
  },
  {
    type: MESSAGE_TYPE_DEBUG,
    name: 'Лог отладки',
    description: 'DEBUG: восстановление подсистемы SSPlanets Recover().',
    admin: true,
  },
];
