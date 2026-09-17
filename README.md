# Mongoose HTTP server on FRDM-IMXRT1186

This example demonstrates a minimal HTTP server running on the FRDM-IMXRT1186 development board using Mongoose and MCUXpresso IDE.

The server provides two responses:

* `GET /api/tick` returns the current system tick as JSON
* Any other request returns a simple text response containing the current system tick

Example:

```text
$ curl http://<BOARD_IP>/api/tick
{"tick":123456}

$ curl http://<BOARD_IP>/
Hi from Mongoose, tick 123456
```

## Build and run

1. Open the project in **MCUXpresso IDE**.
2. Build and flash the project to the `<BOARD_NAME>`.
3. Connect the board to the network.
4. Check the serial output for the board's IP address.
5. Open the IP address in a browser or use `curl`:

```sh
curl http://<BOARD_IP>/
```

For more information about Mongoose, see https://mongoose.ws/.

