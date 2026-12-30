import { useBackend } from '../backend';
import {
  AirlockControllerBase,
  DoorStatus,
  DoorOpen,
  AirlockControllerPressureIndicator,
} from './common/AirlockControllerBase';

import { Button, Table } from '../components';

type Data = {
  chamberPressure: number;
  exteriorStatus: DoorStatus;
  interiorStatus: DoorStatus;
  processing: boolean;
};

export const AirlockController = (_, context) => {
  const { data, act } = useBackend<Data>(context);

  const { processing, exteriorStatus, interiorStatus, chamberPressure } = data;

  return (
    <AirlockControllerBase
      width={420}
      height={208}
      abortEnabled={processing}
      statusItems={[
        {
          title: 'Давление в камере',
          children: (
            <AirlockControllerPressureIndicator value={chamberPressure} />
          ),
        },
      ]}>
      <Table>
        <Table.Row>
          <Table.Cell width="50%">
            <Button
              mb={1}
              fluid
              icon="step-backward"
              content="Цикл наружу"
              disabled={processing}
              onClick={() => act('cycleExterior')}
            />
          </Table.Cell>
          <Table.Cell width="50%">
            <Button
              mb={1}
              fluid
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
              icon="warning"
              content="Внешняя (принуд.)"
              tooltip="Принудительно открыть или закрыть внешнюю дверь"
              color={
                interiorStatus.state === DoorOpen.Open
                  ? 'red'
                  : processing
                    ? 'yellow'
                    : null
              }
              onClick={() => act('forceExterior')}
            />
          </Table.Cell>
          <Table.Cell>
            <Button
              fluid
              icon="warning"
              content="Внутренняя (принуд.)"
              tooltip="Принудительно открыть или закрыть внутреннюю дверь"
              color={
                exteriorStatus.state === DoorOpen.Open
                  ? 'red'
                  : processing
                    ? 'yellow'
                    : null
              }
              onClick={() => act('forceInterior')}
            />
          </Table.Cell>
        </Table.Row>
      </Table>
    </AirlockControllerBase>
  );
};
