# Entity Plugin: Symphony

This plugin adapts Symphony's tracker system to work with Entity, enabling Entity to use Symphony as a swarm provider.

## How It Works

The adapter lives at `lib/symphony_elixir/tracker/entity.ex` in the Symphony repository. It implements the `SymphonyElixir.Tracker` behaviour and reads work items from the Entity Mission Control Swarm API instead of Linear.

## Installation

1. Clone this repository
2. Copy `entity.ex` to your Symphony installation's tracker directory:
   ```bash
   cp entity.ex ~/Code/symphony/elixir/lib/symphony_elixir/tracker/
   ```
3. Add `"entity"` to the tracker kinds in your `config.ex`
4. Restart Symphony

## Configuration

Symphony must be running and reachable. Configure via environment variables:

- `ENTITY_API_URL` - The Entity Swarm API endpoint (default: `http://100.106.69.9:3000/api/swarm`)
- `ENTITY_API_KEY` - Optional API key for authentication

Or via WORKFLOW.md front matter:

```yaml
tracker:
  kind: entity
  endpoint: http://100.104.229.62:3000/api/swarm
  api_key: optional
```

## How Entity Uses This

Entity polls Symphony's swarm API to pick up jobs. The adapter maps Symphony tracker states to Swarm job statuses and vice versa, enabling bidirectional sync between the two systems.
