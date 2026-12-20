Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

# Review der Lean-Aussagen: Tanzschulgesetze Wien, Oö, Stmk (Task B)

Geprüft: `AustrianLawLean/WrTanzG/Bewilligung.lean`, `OoeTanzG/Bewilligung.lean`, `StmkTanzG/Bewilligung.lean`,
`Fragen/Tanzschulen.lean` (nur Lean-Aussagen, Docstrings, Befunde; kein RIS, kein Build). Mutanten wurden im Kopf
durchgespielt (Zahl, Vergleich, Verknüpfung, Wertungszweige). Die Wertungsverknüpfungen `und`, `oder`, `ofBool` wurden
in `Grundlagen/Wertung.lean` nachgelesen (Kleene).

Klasse 1 (verdrehte Ungleichungen, falsche Rundung): keine. `strafeUebersteigt` (3 Monate und 0 Tage nicht, 3 Monate und
1 Tag ja; 180 nicht, 181 ja), `kind…` (`< 24`) und `strafeMax true > strafeMax false` gehen in die richtige Richtung. Die
Randfälle sind beidseitig durch Sätze gedeckt.

## Klasse 2: direkter Widerspruch Prosa gegen Modell

**2.1 `StmkTanzG/Bewilligung.lean`, `berechtigtNachAbs1`, `spaete_untersagung_offen`; `Fragen/Tanzschulen.lean`,
`frage_stmk_untersagung_nach_fuenf_monaten`.**
Kopf (Befund „Berechtigung nach Anzeige“, Lesart „späte Untersagung“), Docstring von `spaete_untersagung_offen` und die
Antwort der Frage sagen: Eine Untersagung nach fünf Monaten (also nach der Frist) ist im Modell `offen`. Der Eingabewert
heißt aber `binnenVierMonatenUntersagt`. `.offen` bedeutet dort „noch nicht entschieden, ob binnen vier Monaten
untersagt wurde“, nicht „spät untersagt“. Der Fall der Frage (Untersagung nach fünf Monaten, binnen vier Monaten nicht)
ist die Eingabe `.nein`. Dafür liefert die Definition `berechtigtNachAbs1 true .nein = .ja` (Satz
`ohne_untersagung_berechtigt`). Das Modell entscheidet die späte Untersagung also still als „berechtigt“ (`ja`),
das Gegenteil dessen, was Kopf, Docstring und Frage behaupten („Das Modell entscheidet das nicht“). Die Frage beweist
`… .offen = .offen` unter der Überschrift „nach fünf Monaten“, das ist ein falsch kodierter Fall. Es verstößt zudem gegen
die Regel „Offene Lesarten nicht im Code entscheiden“. Vorschlag: einen eigenen Offen-Ausgang für „später untersagt“
(zusätzliche Eingabe, etwa `spaeterUntersagt : Wertung`) oder die Prosa ehrlich auf „ja, solange nur die Frist-Eingabe
gilt; späte Untersagung nicht erfasst“ ändern, und den Satz und die Frage entsprechend umbenennen.

## Klasse 3: überzogene Behauptung, Teile nicht mitbewiesen

**3.1 `StmkTanzG/Bewilligung.lean`, `ausschlussNachZ1`, `fahrlaessig_ausschluss` (Kopf: „schließt auch eine fahrlässige
Verurteilung … aus (`fahrlaessig_ausschluss`)“).**
`Verurteilung` hat kein Vorsatz- und kein Rechtskraft-Feld. Der Satz ist `ausschlussNachZ1 {getilgt := false, strafe := .freiheit 12 0} = true`
und kommt in der Form von `vier_monate_ausschluss` ohne jede Fahrlässigkeit aus. Er beweist nichts über Fahrlässigkeit, der
Name und die Prosa versprechen mehr. Die Lesart (kein Vorsatz, keine Rechtskraft nötig) ist zwar im Docstring genannt, aber
fest verdrahtet, und kein Satz zeigt den Unterschied zur Gegenlesart (so verlangt es AGENTS 3.2 „Offene Lesarten“). Die
Antwort von `frage_stmk_vier_monate` nennt dasselbe selbst „offene Auslegungsfrage“. Vorschlag: Vorsatz und Rechtskraft als
`Wertung`-Felder (`.offen`) führen, oder den Satz umbenennen („wortlaut_ohne_vorsatzfeld“) und im Docstring sagen, dass er die
Verdrahtung zeigt, nicht eine Rechtslage.

**3.2 `Fragen/Tanzschulen.lean`, `frage_ooe_untersagung_spaet`.**
Frage: „Ist das zulässig?“, Antwort: „Ja, das Gesetz setzt keine Frist … Bloße Zweifel hätten nicht gereicht.“ Bewiesen ist
nur `berechtigtNachAbs1 true true = .nein ∧ … true false = .ja`: Mit Bescheid gibt es keine Berechtigung, ohne Bescheid
bleibt sie. Das Modell hat keine Zeit (der Kopf sagt es selbst) und keine Rechtmäßigkeit der Untersagung (`untersagt` ist
nur „Bescheid liegt vor“). „Zulässig“, „keine Frist“ und „Zweifel genügen nicht“ trägt kein Satz. Vorschlag: Antwort auf die
Wirkung kürzen oder als Wortlautaussage kennzeichnen (nicht als Satz bewiesen), Frage umformulieren („Entfällt die
Berechtigung mit dem Bescheid?“).

**3.3 `OoeTanzG/Bewilligung.lean`, Kopf „Das Gesetz setzt für die Untersagung keine Frist“ (Befund) und die gleiche
Aussage in `Fragen/Tanzschulen.lean`.**
Gelesen sind nur Auszüge von § 7 Abs 1 und 2; § 7 Abs 3, §§ 4 Satz 2, 12 sind „nicht gelesen“ (siehe „Nicht modelliert“).
„Das Gesetz setzt keine Frist“ ist ein Schluss aus dem Schweigen eines Auszugs. Besser: „§ 7 Abs 2 nennt in dem gelesenen
Auszug keine Frist“.

**3.4 `WrTanzG/Bewilligung.lean`, `strafeMax`, `abs1_hoeher_als_abs2`.**
`strafeMax` ist eine Zahlentabelle (350000 bzw. 210000 Cent), der Satz beweist nur `350000 > 210000` (entfaltet die Definition,
im Docstring nicht als „ausgewiesen“ gekennzeichnet). Mutanten wie 350000 → 350001 oder 210000 → 210001 töten den Satz nicht,
die Beträge sind nirgends festgenagelt. Weiter hat die Funktion keine Verwendung in einer Prüfung oder Frage (Scheinmodell).
Vorschlag: `strafeMax true = 350000` und `strafeMax false = 210000` als Sätze (mit Zitat „3 500 Euro“, „2 100 Euro“) oder die
Definition als Konstanten kennzeichnen.

**3.5 `Fragen/Tanzschulen.lean`, `frage_ooe_betrug_ausschluss`.**
Die Eingabe setzt `sittlichkeit := .nein` still (ein Betrug verletze „die Sittlichkeit“ nicht). Das ist eine entschiedene Wertung,
die in der Antwort nicht als Annahme steht (AGENTS 3.2 „Wer eine Wertung entscheidet, nennt die Annahme dort, wo der Leser das
Ergebnis liest“). Die Antwort „offen“ hängt an dieser Annahme (bei `sittlichkeit := .offen` oder `.ja` wäre das Ergebnis ebenfalls
offen bzw. `ja`). Annahme nennen oder `.offen` setzen.

## Klasse 4: kleinere Unschärfen

**4.1 Satznamen und Befunde sagen mehr als der Satz (Wien, Stmk, Oö).**
`WrTanzG.kind_23_fortfuehrung` / `kindFortfuehrungAlter` und `StmkTanzG.kind_23_fortbetrieb` / `fortbetriebKind` heißen und
heißen im Befund „die Fortführung gilt“; bewiesen ist nur, dass die Altersbedingung noch nicht endet. Z 2 (Rechtsnachfolge)
und Anzeige fehlen. `OoeTanzG.untersagung_wirkt_spaet` sagt „spät“, im Satz gibt es keine Zeit (der Docstring räumt das ein, der
Name nicht). Namen wie `…AlterNochOffen` oder `untersagung_wirkt_ohne_zeitachse` wären ehrlicher.

**4.2 Definitions-Entfaltungen als Schlüsselsatz in der Modultabelle, ohne Kennzeichnung „ausgewiesen“.**
`WrTanzG.unter_grenze_nie_ausschluss`, `OoeTanzG.nicht_in_auskunft_nie_ausschluss`, `StmkTanzG.getilgt_nie_ausschluss`
stehen in der Zeile `-- Modultabelle:` als Beispiele für Sätze. Sie sind `simp [Definition]` bzw. `cases … <;> rfl`, also
nur Entfaltungen von `&&` und `Wertung.und`. Ebenso `OoeTanzG.untersagt_nie_berechtigt`, `WrTanzG.nicht_rechtskraeftig_nie_ausschluss`
(Docstrings ohne den Hinweis „entfaltet die Definition“). Nach AGENTS gehören sie so nicht in Modultabelle oder Befund.

**4.3 `Strafe.freiheit monate tage`: „höchstens 27“ nicht erzwungen (alle drei Module).**
Der Kopf nennt die Annahme, aber `.freiheit 2 40` (über drei Monate und 10 Tage) liefert `strafeUebersteigt = false`.
Es gibt weder Invariante noch Hypothese, und kein Satz zeigt den Fall. Entweder eine `tage < 28`-Hypothese in den
Allsätzen oder einen Beispielsatz zur Eingabe außerhalb der Annahme.

**4.4 Mutanten überleben bei `befugnisNachAbs1` (Wien) und `berechtigtNachAbs1` (Stmk).**
Beide haben nur `untersagt .ja` mit `voraussetzungen/vollstaendig = true` getestet. Der Zweig `.ja => .nein` ließe sich zu
`.ja => if voraussetzungen then .nein else .offen` mutieren, ohne dass ein Satz bricht (Fall `false, .ja` fehlt). Satz
`befugnisNachAbs1 false .ja = .nein` (analog Stmk) ergänzen. Zusätzlich: „Berechtigung `ja`“ bleibt in Stmk bei
`ausschlussNachZ1 = true` bestehen (§ 5 „darf nicht erteilt werden“ gilt laut Docstring unabhängig); das ist im Docstring nur
angedeutet und könnte in `berechtigtNachAbs1` ausdrücklich stehen.

**4.5 `OoeTanzG.verwendungAusreichend (jahre : Nat)`.**
Die Dauer geht in ganzen Jahren ein. Das ist für „mindestens dreijährig“ als „vollendete Jahre“ ausreichend, steht aber
nicht im Docstring; die Regel verlangt Monate oder Tage als kleinste Einheit.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 5, Klasse 4: 5
