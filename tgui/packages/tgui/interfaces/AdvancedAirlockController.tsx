import { useBackend } from '../backend';
import {
  AirlockControllerBase,
  AirlockControllerPressureIndicator,
} from './common/AirlockControllerBase';

import { Button, Table } from '../components';

type Data = {
  externalPressure: number;
  internalPressure: number;
  chamberPressure: number;
  processing: boolean;
  purge: boolean;
  secure: boolean;
};

export const AdvancedAirlockController = (_, context) => {
  const { data, act } = useBackend<Data>(context);

  const {
    processing,
    externalPressure,
    chamberPressure,
    internalPressure,
    secure,
    purge,
  } = data;

  return (
    <AirlockControllerBase
      width={420}
      height={285}
      abortEnabled={processing}
      statusItems={[
        {
          title: 'Внешнее давление',
          children: (
            <AirlockControllerPressureIndicator value={externalPressure} />
          ),
        },
        {
          title: 'Давление в камере',
          children: (
            <AirlockControllerPressureIndicator value={chamberPressure} />
          ),
        },
        {
          title: 'Внутреннее давление',
          children: (
            <AirlockControllerPressureIndicator value={internalPressure} />
          ),
        },
      ]}>
      <Table>
        <Table.Row>
          <Table.Cell width="50%">
            <Button
              fluid
              mb={1}
              icon="step-backward"
              content="Цикл наружу"
              disabled={processing}
              onClick={() => act('cycleExterior')}
            />
          </Table.Cell>
          <Table.Cell width="50%">
            <Button
              fluid
              mb={1}
              icon="step-forward"
              content="Цикл внутрь"
              disabled={processing}
              onClick={() => act('cycleInterior')}
            />
          </Table.Cell>
        </Table.Row>
        <Table.Row>
          <Table.Cell>
            <Button
              fluid
              mb={1}
              icon="warning"
              content="Внешняя (принуд.)"
              tooltip="Принудительно открыть или закрыть внешнюю дверь"
              color={processing ? 'yellow' : null}
              onClick={() => act('forceExterior')}
            />
          </Table.Cell>
          <Table.Cell>
            <Button
              fluid
              mb={1}
              icon="warning"
              content="Внутренняя (принуд.)"
              tooltip="Принудительно открыть или закрыть внутреннюю дверь"
              color={processing ? 'yellow' : null}
              onClick={() => act('forceInterior')}
            />
          </Table.Cell>
        </Table.Row>
        <Table.Row>
          <Table.Cell>
            <Button
              fluid
              icon="refresh"
              content="Продувка"
              disabled={processing}
              color={purge && 'green'}
              onClick={() => act('purge')}
            />
          </Table.Cell>
          <Table.Cell>
            <Button
              fluid
              icon={secure ? 'lock' : 'unlock'}
              content="Блокировка"
              disabled={processing}
              color={secure && 'green'}
              onClick={() => act('secure')}
            />
          </Table.Cell>
        </Table.Row>
      </Table>
    </AirlockControllerBase>
  );
};
