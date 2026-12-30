import { useBackend } from '../backend';
import { Button, Box, Divider, Dropdown, Stack } from '../components';
import { Window } from '../layouts';

// For symmetrical backend defines look in code\game\machinery\fax.dm
enum PaperType {
  Paper = 1,
  Photo = 2,
  Bundle = 3,
}

type Data = {
  scan?: string;
  authenticated: boolean;
  sendCooldown: number;
  paper: string;
  paperName?: string;
  paperType: number;
  destination: string;
  allDepartments: string[];
};

const DEPARTMENT_LABELS: Record<string, string> = {
  'Central Command': 'Центральное Командование',
  "Captain's Office": 'Кабинет Капитана',
  Bridge: 'Мостик',
  'Internal Affairs': 'Отдел внутренних дел',
  Velocity: 'НТС Велосити',
  'HoS Office': 'Кабинет ГСБ',
  'CE Office': 'Кабинет ГИ',
  'CMO Office': 'Кабинет ГВ',
  'RD Office': 'Кабинет НР',
  'HoP Office': 'Кабинет ГП',
  'Chief Engineer Office': 'Кабинет Главного инженера',
  Unknown: 'Неизвестно',
};

export const Fax = (props, context) => {
  const { act, data } = useBackend<Data>(context);
  const {
    scan,
    authenticated,
    sendCooldown,
    paper,
    paperName,
    paperType,
    destination,
    allDepartments,
  } = data;

  const getDepartmentLabel = (dept: string) => DEPARTMENT_LABELS[dept] || dept;
  const labelToDept = new Map<string, string>();
  const departmentOptions = allDepartments.map((dept) => {
    let label = getDepartmentLabel(dept);
    if (labelToDept.has(label) && labelToDept.get(label) !== dept) {
      label = dept;
    }
    labelToDept.set(label, dept);
    return label;
  });
  const selectedLabel =
    Array.from(labelToDept.entries()).find(
      ([, dept]) => dept === destination
    )?.[0] || getDepartmentLabel(destination);

  let paperIcon = '';
  switch (paperType) {
    case PaperType.Paper:
      paperIcon = 'file';
      break;
    case PaperType.Photo:
      paperIcon = 'image';
      break;
    case PaperType.Bundle:
      paperIcon = 'paperclip';
      break;
  }

  return (
    <Window width={480} height={320}>
      <Window.Content>
        <Stack width="100%" textAlign="base">
          <Stack.Item grow bold={1}>
            Подтверждение личности:
          </Stack.Item>
          <Stack.Item>
            <Button
              icon="eject"
              content={scan ? scan : '-------'}
              onClick={() => act('scan')}
              color={!scan ? 'default' : authenticated ? 'green' : 'red'}
              tooltip={
                !scan
                  ? 'Вставьте ID-карту'
                  : authenticated
                    ? 'Доступ разрешён'
                    : 'Доступ запрещён'
              }
            />
          </Stack.Item>
        </Stack>
        <Stack mt={1} width="100%" textAlign="base">
          <Stack.Item grow bold={1}>
            Получатель:
          </Stack.Item>
          <Stack.Item>
            <Dropdown
              minWidth={18}
              textAlign="base"
              selected={selectedLabel}
              options={departmentOptions}
              onSelected={(label) =>
                act('setDestination', { to: labelToDept.get(label) || label })
              }
            />
          </Stack.Item>
        </Stack>
        <Stack>
          <Stack.Item width="100%" textAlign="base" mt={1} bold={1}>
            Вложение:
          </Stack.Item>
          <Stack.Item>
            <Button
              mt={1}
              icon={paperIcon}
              content={paper ? paperName : 'Нет'}
              tooltip={!paper ? 'Вставить документ' : 'Извлечь документ'}
              onClick={() => act('paperinteraction')}
            />
          </Stack.Item>
        </Stack>
        <Box textAlign={'center'} mt={2}>
          <Divider />
          <Button
            icon="fa-solid fa-paper-plane"
            content="Отправить сообщение"
            onClick={() => act('send')}
            disabled={sendCooldown || !paper || !authenticated}
          />
        </Box>
      </Window.Content>
    </Window>
  );
};
