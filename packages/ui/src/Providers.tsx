import * as React from "react";
import { FluentProvider, webLightTheme } from "@fluentui/react-components";

export function IpaProvider(props: { children: React.ReactNode }) {
  return <FluentProvider theme={webLightTheme}>{props.children}</FluentProvider>;
}
