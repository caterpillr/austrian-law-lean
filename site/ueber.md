# Über das Projekt

[Summary in English](#in-english)


## Worum es geht

Gesetze bestehen zum großen Teil aus Definitionen und Regeln, die aufeinander verweisen. Dieses Projekt schreibt
solche Regeln in [Lean 4](https://lean-lang.org) auf, einer Programmiersprache, in der man auch mathematische
Beweise führen kann. Dann werden **Sätze über die Regeln bewiesen**, und Lean prüft jeden Beweis Schritt für
Schritt. Ein falscher Beweis wird nicht angenommen.

Die Adresse lean-hat-recht.at ist ein Wortspiel: Lean hat hier Recht *bekommen*, das österreichische. Dass es immer recht
hat, [behauptet niemand](impressum.html#der-name-lean-hat-recht).

Ein kleines Beispiel. Art 44 Abs 1 B-VG verlangt für ein Verfassungsgesetz „eine Mehrheit von zwei Dritteln der
abgegebenen Stimmen“. In Lean:

```lean
def beschlossen (anwesend ja nein : Nat) : Prop :=
  2 * anwesend ≥ mitglieder ∧ 0 < ja ∧ 3 * ja ≥ 2 * (ja + nein) ∧ ja + nein ≤ anwesend

/-- Wenn mehr als ein Drittel der abgegebenen Stimmen Nein ist, scheitert der Beschluss. -/
theorem sperrminoritaet (a j n : Nat) (h : 3 * n > j + n) : ¬ beschlossen a j n := by
  unfold beschlossen; omega
```

Der Satz gilt für *alle* denkbaren Abstimmungen, nicht nur für ein paar ausprobierte. Und schon das Aufschreiben
zwingt zur Genauigkeit: Die Zahl der Mitglieder des Nationalrates, 183, steht nicht im B-VG, sondern in § 1 der
Nationalrats-Wahlordnung.

## In English

A private hobby project that formalises Austrian law in [Lean 4](https://lean-lang.org), a programming language and
proof assistant: statutes become precise rules, and theorems about them are machine-checked. A proof shows that a
statement holds *in the model*, not that the model reproduces the law correctly; where the law leaves a legal question
open, the model says "open" instead of guessing. **Unofficial, not legal advice**; only the texts published in the
Federal Law Gazette (Bundesgesetzblatt) are binding. This website is in German (target audience: the German-speaking
community); the technical report is in English:
[Austrian Law in Lean 4 (PDF)](https://github.com/haraldschilly/austrian-law-lean/releases/download/bericht-neueste/austrian-law-in-lean4.pdf).
The source code is on [GitHub](https://github.com/haraldschilly/austrian-law-lean).

## Was dabei herauskommt

Formalisieren macht Dinge sichtbar, die beim Lesen leicht untergehen. Drei Beispiele:

- **Zwei Stichtage beim Wahlrecht.** Das Alter zählt am Wahltag, die Staatsbürgerschaft am Stichtag (§ 21 Abs 2
  NRWO). „Mein Kind ist 16, darf es wählen?“ ist erst beantwortbar, wenn klar ist, *wann* es 16 ist.
- **Die Rundung schlägt den Tarif.** Ohne Rundung bedeutet mehr Einkommen nie weniger netto, das ist bewiesen.
  Weil die festgesetzte Einkommensteuer auf volle Euro gerundet wird (§ 39 Abs 3 EStG), kann im Modell ein Cent
  mehr Einkommen 99 Cent weniger netto bedeuten. Mehr als einen Euro kostet die Rundung nie, auch das ist bewiesen.
- **Zwei Wege zum Ja.** Wohnungseigentümer beschließen mit der Mehrheit aller Anteile oder mit zwei Dritteln der
  abgegebenen Stimmen, die zugleich ein Drittel aller Anteile sind (§ 24 Abs 4 WEG). Bewiesen ist: Keiner der
  Wege umfasst den anderen, ein Antrag und sein Gegenteil können nie beide durchgehen, und wer dagegen ist, muss
  Nein stimmen, denn Wegbleiben kann den Beschluss durchgehen lassen.

Alle Befunde, nach Themen geordnet, stehen auf der Seite [Leicht übersehen](befunde.html).

## Fragen an das Gesetz

Mit den erfassten Regeln kann man Fragen stellen, etwa: „Meine Tochter ist am Wahltag 16. Darf sie wählen?“ Die
Frage wird zu einer Aussage, die Antwort zu einem Beweis, den Lean prüft. Wie das geht und was dabei zu beachten
ist, steht auf der Seite [Fragen](fragen.html).

## Fälle

Ein Fall ist ein Sachverhalt wie in einer Prüfung im Jusstudium, gelöst quer über mehrere Gesetze; jeder Schritt der
Lösung ist ein Satz, den Lean beweist. Beispiele aus den sieben Themen:

- **Familie und Erbe:** [Patchwork-Nachlass](faelle/erbfall-patchwork.html), [Schenkung vor dem Tod](faelle/schenkung-vor-dem-tod.html), [Namensrecht](faelle/namensrecht.html)
- **Ausbildung, Arbeit und Soziales:** [Lehre mit 16](faelle/lehrling.html), [Krankenstand und Kündigung](faelle/krankenstand-kuendigung.html), [Pflegegeld](faelle/pflegegeld.html)
- **Wohnen und Bauen:** [Erste Wohnung](faelle/erste-wohnung.html), [Altbauwohnung](faelle/altbauwohnung.html), [Wallbox in der Tiefgarage](faelle/wallbox.html)
- **Kauf, Eigentum und Schulden:** [E-Bike der Großmutter](faelle/e-bike.html), [Lohnpfändung](faelle/lohnpfaendung.html), [Phishing](faelle/phishing.html)
- **Unternehmen und Steuern:** [FlexCo gründen](faelle/flex-co.html), [Bitcoin und der Stichtag 1. März 2021](faelle/kryptowaehrungen.html), [Wegzugsbesteuerung](faelle/wegzugsbesteuerung.html)
- **Strafe und Verwaltung:** [Notwehr und der 15-jährige Komplize](faelle/einbruch-und-notwehr.html), [Verkehrskontrolle](faelle/verkehrskontrolle.html), [Neues Auto in Wien](faelle/autokauf.html)
- **Staat und Bürger:** [Weg zur Staatsbürgerschaft](faelle/einbuergerung.html), [Untersagte Versammlung](faelle/versammlung.html), [Zivildienst](faelle/zivildienst.html)

Alle Fälle stehen auf der Seite [Fälle](faelle.html).

## Praxisfälle

Lean prüft, ob das Modell in sich stimmt. Ob es zur Wirklichkeit passt, zeigen echte Entscheidungen von OGH, VwGH und VfGH:
Kommt das Modell zum selben Ergebnis wie das Gericht? Wenn nicht, wird das Modell korrigiert oder der Widerspruch offen
ausgewiesen, nie der Fall zurechtgebogen. Mehr unter [Praxisfälle](praxisfaelle.html).

## Mietvertrag, Arbeitsvertrag, Statuten

Auch ganze Dokumente lassen sich prüfen: Fehlt etwas, das das Gesetz verlangt? Widerspricht eine Klausel zwingendem Recht?
Das gibt es für Mietverträge, Arbeitsverträge, Vereinsstatuten, die Geschäftsbedingungen von Online-Shops und mehr, siehe
[Prüfungen](pruefungen.html). Beispiele mit vollständigem Ergebnis stehen unter [Ausprobieren](ausprobieren.html).

## Steuern und Abgaben

Wie viele Steuern, Abgaben und Gebühren gibt es in Österreich? Deutlich mehr als 100. Die Seite
[Steuern und Abgaben](steuern.html) zählt sie auf, jede mit dem Gesetz, auf dem sie beruht.

## Körperschaften und Gesellschaften

Welche Einrichtungen ein Gesetz selbst schafft, von der Gemeinde bis zur GmbH, steht mit Anzahl und Fundstelle unter
[Körperschaften und Gesellschaften](koerperschaften.html).

## Papers

Drei Papers beschreiben das Projekt und zwei Anwendungen (jeweils das PDF der neuesten Version):

- [Technical report: Austrian Law in Lean 4 (nur Englisch)](https://github.com/haraldschilly/austrian-law-lean/releases/download/bericht-neueste/austrian-law-in-lean4.pdf)
- [Vergessene Übergangsregel oder eingebaute Formel? Die Klebevignette nach dem 1. Dezember 2026](https://github.com/haraldschilly/austrian-law-lean/releases/download/vignette-neueste/vergessene-uebergangsregel.pdf)
- [Dual-Use-Verträge, formalisiert (zu Huber, ALJ 2018)](https://github.com/haraldschilly/austrian-law-lean/releases/download/huber-2018-neueste/dual-use-vertraege-formalisiert.pdf)

## Wie weit ist das Projekt?

Aktuell umfasst das Projekt <!-- KENNZAHLEN --> (Rechtsstand <!-- STAND -->). Auf der [Karte](karte.html) ist jedes geltende
Gesetz ein Kasten; je mehr davon erfasst ist, desto grüner. Was zu den einzelnen Gesetzen vorliegt, steht unter
[Was bisher erfasst ist](inhalt.html), was als Nächstes kommt, im [Plan](plan.html).

[![Karte aller geltenden Bestimmungen des RIS je Gesetz](umfang.svg)](karte.html)

## Kann man sich darauf verlassen?

- **Die Beweise stimmen.** Lean prüft jeden einzelnen, Lücken sind nicht erlaubt.
- **Der Gesetzestext kommt aus dem RIS**, dem Rechtsinformationssystem des Bundes, und wird regelmäßig auf neue Fassungen
  abgeglichen.
- **Die Übersetzung kann falsch sein.** Ob eine Regel das Gesetz richtig wiedergibt, kann Lean nicht wissen. Das wird
  gegengelesen und an echten Entscheidungen erprobt, Fehler bleiben trotzdem möglich. Gefundene stehen offen in der
  [Liste der Korrekturen](https://github.com/haraldschilly/austrian-law-lean/blob/main/CORRECTIONS.md).

Genauer erklärt das die Seite [Was Lean hier beweist (und was nicht)](was-lean-beweist.html).

## Quellen und Lizenz

Code: Apache License 2.0. Gesetzestexte und Rechtsprechung: Rechtsinformationssystem des Bundes (RIS),
<https://www.ris.bka.gv.at>, Lizenz CC BY 4.0; die OGD-Daten des RIS sind nicht die authentische Fassung.
Hinweise auf Fehler im Modell sind sehr willkommen, gerne als
[Issue auf GitHub](https://github.com/haraldschilly/austrian-law-lean/issues).
