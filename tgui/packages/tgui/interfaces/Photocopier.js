import {
  ProgressBar,
  NumberInput,
  Button,
  Section,
  Box,
  Flex,
} from '../components';
import { useBackend } from '../backend';
import { Window } from '../layouts';

export const Photocopier = (props, context) => {
  const { data } = useBackend(context);
  const { isAI, has_toner, has_item } = data;

  return (
    <Window title="Фотокопир" width={260} height={isAI ? 315 : 240}>
      <Window.Content>
        {has_toner ? (
          <Toner />
        ) : (
          <Section title="Тонер">
            <Box color="average">Картридж с тонером не вставлен.</Box>
          </Section>
        )}
        {has_item ? (
          <Options />
        ) : (
          <Section title="Параметры">
            <Box color="average">Ничего не вставлено.</Box>
          </Section>
        )}
        {!!isAI && <AIOptions />}
      </Window.Content>
    </Window>
  );
};

const Toner = (props, context) => {
  const { act, data } = useBackend(context);
  const { max_toner, current_toner } = data;

  const average_toner = max_toner * 0.66;
  const bad_toner = max_toner * 0.33;

  return (
    <Section title="Тонер">
      <ProgressBar
        ranges={{
          good: [average_toner, max_toner],
          average: [bad_toner, average_toner],
          bad: [0, bad_toner],
        }}
        value={current_toner}
        minValue={0}
        maxValue={max_toner}
      />
    </Section>
  );
};

const Options = (props, context) => {
  const { act, data } = useBackend(context);
  const { num_copies, has_enough_toner } = data;

  return (
    <Section title="Параметры">
      <Flex>
        <Flex.Item mt={0.4} grow={1} color="label">
          Копий:
        </Flex.Item>
        <Flex.Item>
          <NumberInput
            animate
            width={2.6}
            height={1.65}
            step={1}
            stepPixelSize={8}
            minValue={1}
            maxValue={10}
            value={num_copies}
            onDrag={(e, value) =>
              act('set_copies', {
                num_copies: value,
              })
            }
          />
        </Flex.Item>
        <Flex.Item>
          <Button
            ml={0.2}
            icon="copy"
            textAlign="center"
            onClick={() => act('make_copy')}>
            Копировать
          </Button>
        </Flex.Item>
      </Flex>
      <Button
        mt={0.5}
        textAlign="center"
        icon="reply"
        fluid
        onClick={() => act('remove')}>
        Извлечь
      </Button>
    </Section>
  );
};

const AIOptions = (props, context) => {
  const { act, data } = useBackend(context);
  const { can_AI_print } = data;

  return (
    <Section title="Функции ИИ">
      <Box>
        <Button
          fluid
          icon="images"
          textAlign="center"
          disabled={!can_AI_print}
          onClick={() => act('ai_photo')}>
          Напечатать фото из базы
        </Button>
      </Box>
    </Section>
  );
};
