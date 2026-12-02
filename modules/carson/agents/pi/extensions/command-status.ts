import type { ExtensionAPI, Theme } from "@earendil-works/pi-coding-agent";
import { type Component, stripTerminalSequences, truncateToWidth, visibleWidth } from "@earendil-works/pi-tui";

// Wrap the renderer, not the tool: execution and the standard output preview stay unchanged.
class CommandStatus implements Component {
  constructor(
    readonly content: Component,
    private readonly theme: Theme,
    private readonly isError: boolean,
  ) {}

  invalidate() {
    this.content.invalidate();
  }

  render(width: number): string[] {
    const lines = [...this.content.render(width)];
    if (width < 1) return lines;

    const indicator = truncateToWidth(this.theme.fg(this.isError ? "error" : "success", this.isError ? "Err" : "Ok"), width, "");
    // Text components pad their lines to the full width. Measure the timing text,
    // not that padding, and leave command output untouched if no timing row exists.
    const timing = lines.findLastIndex((line) => /^Took\s/.test(stripTerminalSequences(line).trim()));
    if (timing < 0) return lines;

    const available = width - visibleWidth(indicator) - 1;
    if (available < 1) return lines;
    const text = truncateToWidth(stripTerminalSequences(lines[timing]).trim(), available, "");
    lines[timing] = this.theme.fg("muted", text) + " ".repeat(width - visibleWidth(text) - visibleWidth(indicator)) + indicator;
    return lines;
  }
}

export default function (pi: ExtensionAPI) {
  pi.registerToolRenderer((toolName, next) => {
    const original = next();
    if (!["bash", "powershell"].includes(toolName) || !original?.renderResult) return original;

    const renderResult = original.renderResult;
    return {
      ...original,
      renderResult(result, options, theme, context) {
        // Pi passes our wrapper back for reuse; the underlying renderer needs its own component.
        const previous = context.lastComponent;
        const content = renderResult(result, options, theme, {
          ...context,
          lastComponent: previous instanceof CommandStatus ? previous.content : previous,
        });
        if (options.isPartial) return content;
        return new CommandStatus(content, theme, context.isError);
      },
    };
  });
}
