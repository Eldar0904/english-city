import { render, screen } from "@testing-library/react";
import { beforeEach, describe, expect, it } from "vitest";
import App from "../App";

describe("English City", () => {
  beforeEach(() => {
    localStorage.clear();
    window.history.pushState(null, "", "/courses");
  });

  it("shows the catalog from the starter content in Kazakh by default", async () => {
    render(<App />);
    expect(await screen.findByRole("heading", { name: "Ағылшын тілі курстары" })).toBeInTheDocument();
    expect(document.documentElement.lang).toBe("kk");
    expect(await screen.findByText("Pre-Intermediate Course")).toBeInTheDocument();
    expect(screen.getByText("Elementary English")).toBeInTheDocument();
    // Courses with only one or two lessons stay hidden.
    for (const title of ["First Steps", "Clear Pronunciation", "Business English"]) expect(screen.queryByText(title)).not.toBeInTheDocument();
  });

  it("switches the interface to Russian on request", async () => {
    render(<App />);
    (await screen.findByRole("button", { name: "RU" })).click();
    expect(await screen.findByRole("heading", { name: "Курсы английского" })).toBeInTheDocument();
  });
});
