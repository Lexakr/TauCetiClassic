import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  Section,
  Box,
  Button,
  Flex,
  NumberInput,
  LabeledList,
} from '../components';

export const CustomAnnounce = (props, context) => {
  const { act, data } = useBackend(context);
  return (
    <Window title="Создание объявления" width={650} height={500}>
      <Flex height="100%" direction="column">
        <Flex.Item grow={1} position="relative">
          <Window.Content>
            <Section title="Предпросмотр" fill>
              <Box bold fontSize="24px">
                {data.title === null ? '<БЕЗ ЗАГОЛОВКА>' : data.title}
              </Box>
              <Box fontSize="18px">
                {data.subtitle === null ? '<БЕЗ ПОДЗАГОЛОВКА>' : data.subtitle}
              </Box>
              <Box mt={2}>
                {data.message === null ? '<БЕЗ СООБЩЕНИЯ>' : data.message}
              </Box>
              <Box italic>
                {data.announcer !== null && '-'} {data.announcer}
              </Box>
              <Box mt={2}>Текущий звук: «{data.sound}»</Box>
            </Section>
          </Window.Content>
        </Flex.Item>
        <Flex.Item mx={1} mb={1}>
          <Section title="Настройки">
            <LabeledList>
              <LabeledList.Item label="Содержимое">
                <Button
                  content="Заголовок"
                  icon="heading"
                  onClick={() => act('title')}
                />
                <Button
                  ml={1}
                  content="Подзаголовок"
                  icon="paragraph"
                  onClick={() => act('subtitle')}
                />
                <Button
                  ml={1}
                  content="Сообщение"
                  icon="pencil-alt"
                  onClick={() => act('message')}
                />
                <Button
                  ml={1}
                  mr={2}
                  content="Отправитель"
                  icon="bullhorn"
                  onClick={() => act('announcer')}
                />
              </LabeledList.Item>
              <LabeledList.Item label="Вывод">
                <Button
                  content="Чат"
                  icon="comments"
                  selected={data.flags.text}
                  onClick={() => act('flag_text')}
                />
                <Button
                  mx={1}
                  content="Звук"
                  icon="volume-up"
                  selected={data.flags.sound}
                  onClick={() => act('flag_sound')}
                />
                <Button
                  content="Консоли"
                  icon="sticky-note"
                  selected={data.flags.comms}
                  onClick={() => act('flag_comms')}
                />
              </LabeledList.Item>
              <LabeledList.Item label="Звук">
                <Button
                  content="Из списка"
                  icon="list"
                  disabled={!data.rights.funevent}
                  onClick={() => act('sound_select')}
                />
                <Button
                  ml={1}
                  content="Загрузить"
                  icon="file-upload"
                  disabled={!(data.rights.sound && data.rights.funevent)}
                  onClick={() => act('sound_upload')}
                />
              </LabeledList.Item>
              <LabeledList.Item label="Громкость">
                <NumberInput
                  animated
                  ml={1}
                  value={parseInt(data.volume, 10)}
                  disabled={!(data.rights.sound && data.rights.funevent)}
                  width="60px"
                  step={1}
                  unit="%"
                  minValue={0}
                  maxValue={200}
                  onChange={(e, value) =>
                    act('volume', {
                      volume: value,
                    })
                  }
                />
                <Button
                  ml={1}
                  content="Тест"
                  icon="user"
                  onClick={() =>
                    act('test', {
                      source: 'admin',
                    })
                  }
                />
                <Button
                  ml={1}
                  content="Образец"
                  icon="closed-captioning"
                  onClick={() =>
                    act('test', {
                      source: 'sample',
                    })
                  }
                />
              </LabeledList.Item>
            </LabeledList>
            <Box mt={2} mb={1}>
              <Button
                content="Выбрать шаблон"
                icon="archive"
                disabled={!data.rights.funevent}
                onClick={() => act('preset_select')}
              />
            </Box>
            <Box>
              <Button
                content="Отправить объявление"
                onClick={() => act('announce')}
              />
            </Box>
          </Section>
        </Flex.Item>
      </Flex>
    </Window>
  );
};
