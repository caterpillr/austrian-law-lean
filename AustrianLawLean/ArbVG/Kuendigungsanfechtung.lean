import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kündigungsanfechtung im Betrieb mit Betriebsrat (§§ 105, 107 ArbVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 105
(`NOR40245727`), § 107 (`NOR40123098`).

Zitate:
* **§ 105 Abs 1 ArbVG:** „Der Betriebsinhaber hat vor jeder Kündigung eines Arbeitnehmers den
  Betriebsrat zu verständigen, der innerhalb einer Woche hierzu Stellung nehmen kann.“
* **§ 105 Abs 2 Satz 2 ArbVG:** „Eine vor Ablauf dieser Frist ausgesprochene Kündigung ist
  rechtsunwirksam, es sei denn, dass der Betriebsrat eine Stellungnahme bereits abgegeben hat.“
* **§ 105 Abs 3 ArbVG** (gekürzt): „Die Kündigung kann beim Gericht angefochten werden, wenn 1. die
  Kündigung a) wegen des Beitrittes oder der Mitgliedschaft des Arbeitnehmers zu Gewerkschaften; b)
  wegen seiner Tätigkeit in Gewerkschaften; c) wegen Einberufung der Betriebsversammlung durch den
  Arbeitnehmer; d) wegen seiner Tätigkeit als Mitglied des Wahlvorstandes, einer Wahlkommission oder
  als Wahlzeuge; e) wegen seiner Bewerbung um eine Mitgliedschaft zum Betriebsrat oder wegen einer
  früheren Tätigkeit im Betriebsrat; f) wegen seiner Tätigkeit als Mitglied der Schlichtungsstelle;
  g) wegen seiner Tätigkeit als Sicherheitsvertrauensperson, Sicherheitsfachkraft oder
  Arbeitsmediziner […]; h) wegen der bevorstehenden Einberufung des Arbeitnehmers zum Präsenz- oder
  Ausbildungsdienst oder Zuweisung zum Zivildienst […]; i) wegen der offenbar nicht unberechtigten
  Geltendmachung vom Arbeitgeber in Frage gestellter Ansprüche aus dem Arbeitsverhältnis durch den
  Arbeitnehmer; j) wegen seiner Tätigkeit als Sprecher gemäß § 177 Abs. 1 erfolgt ist oder 2. die
  Kündigung sozial ungerechtfertigt und der gekündigte Arbeitnehmer bereits sechs Monate im Betrieb
  oder Unternehmen, dem der Betrieb angehört, beschäftigt ist. Sozial ungerechtfertigt ist eine
  Kündigung, die wesentliche Interessen des Arbeitnehmers beeinträchtigt, es sei denn, der
  Betriebsinhaber erbringt den Nachweis, dass die Kündigung a) durch Umstände, die in der Person des
  Arbeitnehmers gelegen sind und die betrieblichen Interessen nachteilig berühren oder b) durch
  betriebliche Erfordernisse, die einer Weiterbeschäftigung des Arbeitnehmers entgegenstehen,
  begründet ist.“
* **§ 105 Abs 3c ArbVG:** „Hat der Betriebsrat gegen eine Kündigung gemäß Abs. 3 Z 2 lit. b
  ausdrücklich Widerspruch erhoben, so ist die Kündigung des Arbeitnehmers sozial ungerechtfertigt,
  wenn ein Vergleich sozialer Gesichtspunkte für den Gekündigten eine größere soziale Härte als für
  andere Arbeitnehmer des gleichen Betriebes und derselben Tätigkeitssparte, deren Arbeit der
  Gekündigte zu leisten fähig und willens ist, ergibt.“
* **§ 105 Abs 4 ArbVG** (Auszug): „Der Betriebsrat kann auf Verlangen des gekündigten Arbeitnehmers
  binnen einer Woche nach Verständigung vom Ausspruch der Kündigung diese beim Gericht anfechten,
  wenn er der Kündigungsabsicht ausdrücklich widersprochen hat. Kommt der Betriebsrat dem Verlangen
  des Arbeitnehmers nicht nach, so kann dieser innerhalb von zwei Wochen nach Ablauf der für den
  Betriebsrat geltenden Frist die Kündigung selbst beim Gericht anfechten. Hat der Betriebsrat
  innerhalb der Frist des Abs. 1 keine Stellungnahme abgegeben, so kann der Arbeitnehmer innerhalb
  von zwei Wochen nach Zugang der Kündigung diese beim Gericht selbst anfechten; in diesem Fall ist
  ein Vergleich sozialer Gesichtspunkte im Sinne des Abs. 3c nicht vorzunehmen. […] Hat der
  Betriebsrat der beabsichtigten Kündigung innerhalb der in Abs. 1 genannten Frist ausdrücklich
  zugestimmt, so kann der Arbeitnehmer innerhalb von zwei Wochen nach Zugang der Kündigung diese beim
  Gericht anfechten, soweit Abs. 6 nicht anderes bestimmt.“
* **§ 105 Abs 5 ArbVG:** „Insoweit sich der Kläger im Zuge des Verfahrens auf einen Anfechtungsgrund
  im Sinne des Abs. 3 Z 1 beruft, hat er diesen glaubhaft zu machen. Die Anfechtungsklage ist
  abzuweisen, wenn bei Abwägung aller Umstände eine höhere Wahrscheinlichkeit dafür spricht, dass ein
  anderes vom Arbeitgeber glaubhaft gemachtes Motiv für die Kündigung ausschlaggebend war.“
* **§ 105 Abs 6 ArbVG:** „Hat der Betriebsrat der beabsichtigten Kündigung innerhalb der in Abs. 1
  genannten Frist ausdrücklich zugestimmt, so kann die Kündigung gemäß Abs. 3 Z 2 nicht angefochten
  werden.“
* **§ 105 Abs 7 ArbVG:** „Gibt das Gericht der Anfechtungsklage statt, so ist die Kündigung
  rechtsunwirksam.“
* **§ 107 ArbVG:** „In Betrieben, in denen Betriebsräte zu errichten sind, solche aber nicht
  bestehen, kann der betroffene Arbeitnehmer binnen zwei Wochen nach Zugang der Kündigung oder der
  Entlassung diese beim Gericht anfechten. § 105 Abs. 4a ist anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (Review 6. 12. 2026): OGH zu § 105 ArbVG (Rechtssätze). „Wesentliche Interessen“ und der
Vergleich sozialer Gesichtspunkte sind unbestimmte Rechtsbegriffe, die das Gericht im Einzelfall
füllt; sie sind hier Parameter (die Wertung „wesentliche Interessen beeinträchtigt“ seit AP 209c vom Typ
`Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`). Die Rechtssätze zeigen, wie das Gericht sie füllt.

* **OGH RS0109390** (ECLI:AT:OGH0002:1998:RS0109390, zuletzt 2013-11-29): »Als "keine Stellungnahme"
  ist jede Stellungnahme des Betriebsrates anzusehen, die weder als ausdrücklicher Widerspruch, noch
  als ausdrückliche Zustimmung zu qualifizieren ist.« Das ist die Bedeutung von
  `BrStellung.keineStellungnahme`.
* **OGH RS0052036** (zuletzt 2022-04-22): »Im Fall des rechtzeitigen Widerspruches des Betriebsrates
  gegen die Kündigungsabsicht hat der Arbeitnehmer nur ein subsidiäres Anfechtungsrecht (§ 48
  ASGG).« **RS0102517** (zuletzt 2022-08-31): Das Verlangen des Arbeitnehmers auf Anfechtung könne »bereits vor Beginn der Anfechtungsfrist gestellt werden«, es müsse »nur mit dem Kündigungsfall in
  einem zeitlichen und rechtlichen Zusammenhang stehen«. **RS0133000** (zuletzt 2020-01-24): »Das
  Recht auf Kündigungsanfechtung geht auch dann nicht auf den Arbeitnehmer über, wenn sich
  herausstellt, dass der Betriebsrat einem (tatsächlich nicht gestellten) Verlangen auf Anfechtung
  der Kündigung jedenfalls nicht entsprochen hätte.« Im Modell: `arbeitnehmerLetzterTag`.
* **OGH RS0116698** (zuletzt 2025-11-27): Bei der Anfechtung wegen Sozialwidrigkeit sei zunächst zu prüfen, ob wesentliche Interessen beeinträchtigt werden, dann das Vorliegen von Rechtfertigungsgründen und eine Interessenabwägung; wer weiterbeschäftigt werden könne, dem sei ein freier Arbeitsplatz anzubieten (»Unterlässt der Arbeitgeber dieses Anbot, so ist die
  Kündigung sozial ungerechtfertigt.«). **RS0051942** (zuletzt 2025-11-27): Die Kündigung sei nur gerechtfertigt, wenn im gesamten Betrieb »gerade für den betroffenen Arbeitnehmer kein Bedarf
  mehr gegeben ist«. Beides füllt die Parameter `personRechtfertigt` und `betriebRechtfertigt` und
  ist im Modell nicht abgebildet; **RS0051818** verlangt zudem eine Abwägung der Interessen, wenn
  Umstände in der Person betriebliche Interessen berühren (siehe `Nicht modelliert`).

## Spannungen

### Nach Widerspruch ficht der Arbeitnehmer nur an, wenn er den Betriebsrat vorher verlangt hat
**Art:** Höchstgericht

**Wortlaut:** § 105 Abs 4 ArbVG: „Kommt der Betriebsrat dem Verlangen des Arbeitnehmers nicht nach, so kann dieser innerhalb von zwei Wochen nach Ablauf der für den Betriebsrat geltenden Frist die Kündigung selbst beim Gericht anfechten“ (`NOR40245727`). Ob das Recht auch entsteht, wenn der Arbeitnehmer nie verlangt hat, sagt der Wortlaut nicht ausdrücklich.

**Rechtsprechung:** OGH, RS0133000: Das Recht „geht auch dann nicht auf den Arbeitnehmer über, wenn sich herausstellt, dass der Betriebsrat einem (tatsächlich nicht gestellten) Verlangen auf Anfechtung der Kündigung jedenfalls nicht entsprochen hätte“; RS0052036: nur ein „subsidiäres Anfechtungsrecht“.

**Modell:** `arbeitnehmerLetzterTag` gibt nach Widerspruch ohne Verlangen `none` (kein Anfechtungsrecht des Arbeitnehmers); der Unterschied steht in `ohne_verlangen_kein_recht` und `mit_verlangen_wie_letzterTag`.

## Befunde

* **Zustimmung des Betriebsrats schließt die Sozialwidrigkeit aus
  (`zustimmung_schliesst_sozialwidrigkeit_aus`):** Hat der Betriebsrat der Kündigung innerhalb
  einer Woche ausdrücklich zugestimmt, kann sie wegen Sozialwidrigkeit nicht angefochten werden
  (Abs 6). Die Anfechtung wegen eines verpönten Motivs bleibt möglich
  (`motiv_unabhaengig_vom_betriebsrat`).
* **Sechs Monate Wartezeit (`wartezeit_sechs_monate`):** Wer weniger als sechs Monate im Betrieb oder
  Unternehmen ist, kann wegen Sozialwidrigkeit nicht anfechten.
* **Sozialvergleich nur nach Widerspruch (`sozialvergleich_nur_nach_widerspruch`):** Nur wenn der
  Betriebsrat ausdrücklich widersprochen hat, ist ein Vergleich sozialer Gesichtspunkte vorzunehmen;
  sonst ist er für das Ergebnis ohne Bedeutung.
* **Fristen (`frist_ohne_widerspruch_zwei_wochen`, `frist_mit_widerspruch_laenger`):** Ohne
  Widerspruch hat der Arbeitnehmer zwei Wochen ab Zugang. Hat der Betriebsrat widersprochen, hat
  der Betriebsrat eine Woche ab Verständigung, der Arbeitnehmer danach noch zwei Wochen, also drei
  Wochen ab der Verständigung, aber nur, wenn er den Betriebsrat zur Anfechtung verlangt hat
  (`ohne_verlangen_kein_recht`, RS0133000); die Frist läuft damit nie kürzer als ohne Widerspruch.
* **Kündigung vor Ablauf der Wochenfrist (`kuendigung_vor_ablauf_unwirksam`):** Eine Kündigung
  innerhalb der Woche, in der der Betriebsrat Stellung nehmen kann, ist rechtsunwirksam, außer er hat
  schon Stellung genommen (§ 105 Abs 2).

**Annahmen:** Zeitpunkte sind ganze Tage; Tag 0 ist der Zugang der Kündigung. Eine Frist von „einer
Woche“ oder „zwei Wochen“ endet mit dem Ablauf des 7. bzw. 14. Tages; die Berechnung nach
Kalender, Wochenenden und Feiertagen ist nicht modelliert. Der Betriebsrat wird am Tag der
Verständigung vom Ausspruch (`verstaendigung`) informiert; der Normalfall ist Tag 0.

* **Wesentliche Interessen und ihre Rechtfertigung sind Wertungen, `offen` ist nicht „nein“ (AP 209c, `sozial`, `ausgang`,
  `sozial_wie_bisher`, `ausgang_wie_bisher`, `sozialwidrigW_monoton_exakt`, `ausgang_monoton_exakt`):** Ob die Kündigung
  wesentliche Interessen des Arbeitnehmers beeinträchtigt (§ 105 Abs 3 Z 2 Satz 2), war ein `Bool := false`; ohne Angabe
  lieferte die Prüfung still „keine wesentliche Beeinträchtigung“, also keine Sozialwidrigkeit. Jetzt ist es eine `Wertung`
  (Voreinstellung `offen`). Was aus den Tatsachen feststeht, geht vor: Wartezeit nicht erfüllt und Zustimmung des Betriebsrats
  (Abs 6) entscheiden auch bei offener Wertung. Sonst ist `sozial` bei offener Wertung `Sozial.wesentlicheInteressenOffen`, und
  `ausgang` hat den Offen-Ausgang `Ausgang.sozialwidrigkeitOffen`; steht aber schon fest, dass der Betriebsinhaber die Kündigung
  rechtfertigt, ist die Kündigung bei jeder Entscheidung der Wertung nicht sozialwidrig: `ohneErfolgImModell` mit dem Grund
  `wesentlicheInteressenOffen`.
* **Gruppe 7 (AP 209c, Issue #804): auch die Rechtfertigung, der Härtevergleich und das überwiegende andere Motiv sind
  Wertungen.** `personRechtfertigt` (Abs 3 Z 2 lit a: in der Person des Arbeitnehmers gelegene Gründe),
  `betriebRechtfertigt` (lit b: betriebliche Erfordernisse), `sozialvergleichHaerter` (Abs 3c: Sozialvergleich) und
  `anderesMotivWahrscheinlicher` (Abs 5: ein anderes Motiv ist wahrscheinlicher) waren `Bool := false`; sie sind unbestimmte
  Rechtsbegriffe und Beweiswürdigung des Gerichts, und ohne Angabe nahm das Modell still „keine Rechtfertigung“, also
  Sozialwidrigkeit, an. Jetzt sind sie `Wertung` mit Voreinstellung `offen`. Neue Offen-Ausgänge: `Sozial.rechtfertigungOffen`
  (Person, Betrieb oder Härtevergleich offen, und keiner entscheidet die Rechtfertigung), `Sozial.gerechtfertigtGrundOffen`
  (die Rechtfertigung steht fest, nur ob durch Person oder Betrieb, ist offen) und `Ausgang.motivOffen` (ein glaubhaft gemachtes
  Motiv, aber ob ein anderes wahrscheinlicher ist, ist offen). Feststehendes schlägt Offenes: Ist die Rechtfertigung durch die
  Person oder den Betrieb ohne den Härtevergleich entschieden, schadet ein offener Rest nicht. Die Sozialwidrigkeit rechnet
  als `sozialwidrigW` in Kleene-Logik; jede der Wertungen kommt genau einmal vor (read-once), daher ist `sozialwidrigW` exakt
  (`sozialwidrigW_exakt`) und monoton. Mit entschiedenen Wertungen rechnet alles wie bisher (`sozial_wie_bisher`,
  `sozialwidrigW_wie_bisher`, `ausgang_wie_bisher`). Monotonie und Exaktheit von `ausgang` (bis auf den Grund einer
  Erfolglosigkeit, `Ausgang.GleichBisAufGrund`) sind in der Sprache von `Grundlagen.WertungSchnittstelle` bewiesen. `sozial`
  (der Grund) ist monoton und exakt (`sozial_monoton_exakt`, mit den drei Offen-Ausgängen von `Sozial`); die Exaktheit der
  Entscheidung (sozialwidrig oder nicht) steckt in `sozialwidrigW_exakt` und `ausgang_exakt`.
* **Sicht ohne Grund `unwirksamW` (Paket F2, Issue #852, `unwirksamW_ja_gdw`, `unwirksamW_monoton_exakt`, `unwirksamW_beispiele`):**
  Neben `ausgang` gibt es die Antwort auf die Frage, ob die Kündigung rechtsunwirksam ist (wegen eines verpönten Motivs oder wegen
  Sozialwidrigkeit, also nach erfolgreicher Anfechtungsklage, Abs 7; `nein` heißt nicht, dass die Kündigung wirksam wäre: die
  Unwirksamkeit einer vor Ablauf der Wochenfrist ausgesprochenen Kündigung nach Abs 2 Satz 2 und die Klagefrist gehören nicht dazu), als `Wertung`: `ja` bei `unwirksamWegenMotiv` und `unwirksamWegenSozialwidrigkeit` und auch bei `motivOffen`, wenn
  die Sozialwidrigkeit feststeht (`sozialwidrigW` ist `ja`: ist das Motiv nicht erfolgreich, ist die Kündigung sozialwidrig unwirksam, sonst
  wegen des Motivs; der Grund ist offen, die Unwirksamkeit steht fest), `nein` bei `ohneErfolgImModell`, `offen` sonst. Im Gitter des
  Pakets (Motiv gegeben oder nicht, 72 Monate im Betrieb, keine Stellungnahme des Betriebsrats, fünf Wertungen je dreiwertig: 486 Eingaben)
  ist `ausgang` in 165 Fällen offen, davon in 3 `motivOffen` mit feststehender Sozialwidrigkeit (wesentliche Interessen `ja`, Person und
  Betrieb `nein`, Härtevergleich beliebig): dort ist die Sicht `ja`, in den übrigen 162 `offen`; einen offenen
  Ausgang mit der Sicht `nein` gibt es nicht (`offen` oder `nein` ist nie `nein`). Bestehende Ergebnisse ändern sich nicht. Regel dazu:
  AGENTS.md 3.2.

## Nicht modelliert

* Die Hemmung der Anfechtungsfristen vom 16. März bis 30. April 2020 (§ 170 Abs 2): Die Tage ab Zugang dieses Moduls rechnen sie nicht; die Fristen mit
  Kalenderdaten in `ArbVG.Kuendigungsverfahren` rechnen sie. Die Tageszahlen dieses Moduls gelten nur ohne Hemmung und ohne die Verschiebung nach § 33 Abs 2
  AVG (freier letzter Tag).
* Rechtsfolgen und Fortsetzung des Arbeitsverhältnisses nach Abs 7, die Kündigungsfrist selbst (nicht vom ArbVG geregelt).
* Entlassung (§ 106), Klagsrücknahme (Abs 4 Satz 5), unzuständiges Gericht (Abs 4a) und Abs 3a und 3b stehen in `ArbVG.Kuendigungsschutz105`; der
  Sozialvergleich selbst ist ein Parameter. Ob eine Stellungnahme „Stellung genommen“ im Sinn von Abs 2 Satz 2 ist, die weder
  zustimmt noch widerspricht: Für `keineStellungnahme` gilt RS0109390; dass sie zugleich die Sperre
  des Abs 2 Satz 2 beendet, folgt aus dem Wortlaut („eine Stellungnahme bereits abgegeben“) und ist
  nicht durch einen Rechtssatz belegt.
* Die Interessenabwägung nach RS0051818 und die Prüfstufen nach RS0116698 (Weiterbeschäftigung auf
  einem freien Arbeitsplatz, Kündigung als letztes Mittel): Das Modell kennt nur die Wertungen `personRechtfertigt` und `betriebRechtfertigt` als Ganzes.
* Die Prüfung, ob das ArbVG anwendbar ist (Betriebe mit Betriebsrat, Ausnahmen nach § 33).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 107 ArbVG | `zustimmung_schliesst_sozialwidrigkeit_aus`, `motiv_unabhaengig_vom_betriebsrat`, `wartezeit_sechs_monate`, `frist_mit_widerspruch_laenger`, `sozialwidrigW_exakt`, `ausgang_exakt`, `unwirksamW` (Sicht ohne Grund), `unwirksamW_exakt`

namespace AustrianLawLean.ArbVG.Kuendigungsanfechtung

/-- Verpönte Motive nach § 105 Abs 3 Z 1 lit a bis j. -/
inductive Motiv where
  /-- lit a: Beitritt oder Mitgliedschaft zu Gewerkschaften. -/
  | gewerkschaftBeitrittOderMitgliedschaft
  /-- lit b: Tätigkeit in Gewerkschaften. -/
  | gewerkschaftTaetigkeit
  /-- lit c: Einberufung der Betriebsversammlung. -/
  | betriebsversammlungEinberufen
  /-- lit d: Tätigkeit im Wahlvorstand, in einer Wahlkommission oder als Wahlzeuge. -/
  | wahlvorstandWahlkommissionWahlzeuge
  /-- lit e: Bewerbung um eine Mitgliedschaft zum Betriebsrat oder frühere Betriebsratstätigkeit. -/
  | betriebsratBewerbungOderFruehereTaetigkeit
  /-- lit f: Tätigkeit in der Schlichtungsstelle. -/
  | schlichtungsstelle
  /-- lit g: Tätigkeit als Sicherheitsvertrauensperson, Sicherheitsfachkraft oder
      Arbeitsmediziner. -/
  | sicherheitsvertrauenspersonUndAehnliche
  /-- lit h: bevorstehender Präsenz-, Ausbildungs- oder Zivildienst. -/
  | praesenzOderZivildienst
  /-- lit i: offenbar nicht unberechtigte Geltendmachung von Ansprüchen aus dem
      Arbeitsverhältnis. -/
  | anspruchsgeltendmachung
  /-- lit j: Tätigkeit als Sprecher nach § 177 Abs 1. -/
  | sprecher
  deriving DecidableEq, Repr

/-- Haltung des Betriebsrats zur beabsichtigten Kündigung (§ 105 Abs 1, 4, 6). -/
inductive BrStellung where
  /-- Innerhalb der Wochenfrist keine Stellungnahme (§ 105 Abs 4 Satz 4). -/
  | keineStellungnahme
  /-- Ausdrücklicher Widerspruch (§ 105 Abs 4 Satz 2). -/
  | widerspruch
  /-- Ausdrückliche Zustimmung innerhalb der Frist (§ 105 Abs 4 Satz 6, Abs 6). -/
  | zustimmung
  deriving DecidableEq, Repr

/-- Die Kündigung samt den Tatsachen, die das Gericht prüft (die Rechtsbegriffe sind Parameter). -/
structure Kuendigung where
  /-- Monate im Betrieb oder Unternehmen (§ 105 Abs 3 Z 2: mindestens sechs). -/
  monateImBetrieb : Nat
  brStellung : BrStellung
  /-- Behaupteter und glaubhaft gemachter Anfechtungsgrund nach Abs 3 Z 1 (Abs 5 Satz 1). -/
  motiv : Option Motiv := none
  /-- Abs 5 Satz 2: Ein anderes, vom Arbeitgeber glaubhaft gemachtes Motiv ist bei Abwägung aller Umstände wahrscheinlicher
      (richterliche Würdigung, Wertung; Voreinstellung `offen`, nicht entschieden; seit AP 209c Gruppe 7 `Wertung`, früher
      `Bool := false`). -/
  anderesMotivWahrscheinlicher : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 3 Z 2: Die Kündigung beeinträchtigt wesentliche Interessen des Arbeitnehmers (unbestimmter Rechtsbegriff, Wertung;
      Voreinstellung `offen`, nicht entschieden; seit AP 209c `Wertung`, früher `Bool := false`). -/
  wesentlicheInteressenBeeintraechtigt : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 3 Z 2 lit a: Der Betriebsinhaber hat nachgewiesen, dass die Kündigung durch Umstände in der Person begründet ist, die die
      betrieblichen Interessen nachteilig berühren (Beurteilung des Gerichts, Wertung; Nachweis und „begründet“ bleiben ein Feld;
      Voreinstellung `offen`, nicht entschieden; seit AP 209c Gruppe 7 `Wertung`, früher `Bool := false`). -/
  personRechtfertigt : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 3 Z 2 lit b: Der Betriebsinhaber hat nachgewiesen, dass die Kündigung durch betriebliche Erfordernisse begründet ist, die
      einer Weiterbeschäftigung entgegenstehen (Beurteilung des Gerichts, Wertung; Voreinstellung `offen`; seit AP 209c Gruppe 7
      `Wertung`, früher `Bool := false`). -/
  betriebRechtfertigt : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 3c: Der Vergleich sozialer Gesichtspunkte ergibt für den Gekündigten größere Härte (Würdigung, Wertung; zählt nur nach
      Widerspruch des Betriebsrats; Voreinstellung `offen`; seit AP 209c Gruppe 7 `Wertung`, früher `Bool := false`). -/
  sozialvergleichHaerter : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung der Sozialwidrigkeit (§ 105 Abs 3 Z 2, 3c, 6). -/
inductive Sozial where
  | wartezeitNichtErfuellt
  | ausgeschlossenDurchZustimmung
  | keineWesentlicheBeeintraechtigung
  | gerechtfertigtDurchPerson
  | gerechtfertigtDurchBetrieb
  | sozialwidrig
  /-- Wartezeit erfüllt, keine Zustimmung des Betriebsrats, aber ob die Kündigung wesentliche Interessen beeinträchtigt, ist
      `offen` (AP 209c): Ob sie sozialwidrig ist, steht nicht fest. -/
  | wesentlicheInteressenOffen
  /-- Wartezeit erfüllt, keine Zustimmung, wesentliche Interessen beeinträchtigt (`ja`), aber ob der Betriebsinhaber die Kündigung
      rechtfertigt (`personRechtfertigt`, `betriebRechtfertigt`, `sozialvergleichHaerter`), ist `offen` (AP 209c Gruppe 7): Ob die
      Kündigung sozialwidrig ist, steht nicht fest. -/
  | rechtfertigungOffen
  /-- Wie `rechtfertigungOffen`, aber die Kündigung ist **jedenfalls** gerechtfertigt (betriebliche Erfordernisse tragen sie ohne
      Härtevergleich), nur ob zusätzlich Umstände in der Person (`personRechtfertigt` offen) sie rechtfertigen, ist offen: nicht
      sozialwidrig, der Grund der Rechtfertigung offen (AP 209c Gruppe 7). -/
  | gerechtfertigtGrundOffen
  deriving DecidableEq, Repr

/-- Abs 3 Z 2 lit b mit Abs 3c als Wertung: Die betrieblichen Erfordernisse rechtfertigen die Kündigung (`betriebRechtfertigt`),
    und der Härtevergleich beseitigt das nicht: Hat der Betriebsrat widersprochen (`brStellung = widerspruch`), darf der Vergleich
    sozialer Gesichtspunkte keine größere Härte ergeben (`nicht sozialvergleichHaerter`); sonst zählt er nicht (Kleene-„und“).
@key p105/abs4/satz4 -/
def Kuendigung.betriebW (k : Kuendigung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und k.betriebRechtfertigt
    (Grundlagen.Wertung.Wertung.nicht
      (Grundlagen.Wertung.Wertung.und
        (Grundlagen.Wertung.Wertung.ofBool (decide (k.brStellung = .widerspruch))) k.sozialvergleichHaerter))

/-- § 105 Abs 3 Z 2 lit a und b, Abs 3c als Wertung: Der Betriebsinhaber rechtfertigt die Kündigung durch Umstände in der Person
    (lit a) oder durch betriebliche Erfordernisse ohne durchschlagenden Härtevergleich (lit b, `Kuendigung.betriebW`): Kleene-„oder“.
    Steht eines von beiden fest, steht es fest, auch wenn das andere offen ist. -/
def rechtfertigungW (k : Kuendigung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder k.personRechtfertigt k.betriebW

/-- § 105 Abs 3 Z 2 lit a und b, Abs 3c: Der Ausgang, **wenn** die Kündigung wesentliche Interessen beeinträchtigt: gerechtfertigt
    durch Umstände in der Person (lit a), gerechtfertigt durch betriebliche Erfordernisse (lit b; bei Widerspruch des
    Betriebsrats und größerer Härte nach Abs 3c nicht), sonst sozialwidrig. Ist die Rechtfertigung offen (`rechtfertigungW`),
    ist der Ausgang `rechtfertigungOffen`; steht sie fest, aber ist nur der Grund offen (Person oder Betrieb),
    `gerechtfertigtGrundOffen`. -/
def sozialBeiBeeintraechtigung (k : Kuendigung) : Sozial :=
  match rechtfertigungW k with
  | .ja =>
    match k.personRechtfertigt with
    | .ja => .gerechtfertigtDurchPerson
    | .nein => .gerechtfertigtDurchBetrieb
    | .offen => .gerechtfertigtGrundOffen
  | .nein => .sozialwidrig
  | .offen => .rechtfertigungOffen

/-- § 105 Abs 3 Z 2, 3c und 6: Sozialwidrig ist die Kündigung, wenn der Arbeitnehmer mindestens
    sechs Monate im Betrieb ist, der Betriebsrat nicht zugestimmt hat, wesentliche Interessen
    beeinträchtigt sind und der Betriebsinhaber weder Umstände in der Person (lit a) noch betriebliche
    Erfordernisse (lit b) nachweist. Hat der Betriebsrat widersprochen und ergibt der Vergleich
    sozialer Gesichtspunkte größere Härte, rechtfertigen betriebliche Erfordernisse nicht (Abs 3c;
    hier nach dem Wortlaut so ausgelegt, dass die Härte die Rechtfertigung nach lit b beseitigt).
    Die Wartezeit und die Zustimmung des Betriebsrats gehen vor (feststehend schlägt offen); ist erst dann
    `wesentlicheInteressenBeeintraechtigt` offen, ist das Ergebnis `wesentlicheInteressenOffen`.
@key p105/abs3/z2/satz1
@key p105/abs3/z2/satz2
@key p105/abs3/z2/lita
@key p105/abs3/z2/litb
@key p105/abs3/z2/s1
@key p105/abs3c
@key p105/abs6 -/
def sozial (k : Kuendigung) : Sozial :=
  if k.monateImBetrieb < 6 then .wartezeitNichtErfuellt
  else if k.brStellung = .zustimmung then .ausgeschlossenDurchZustimmung
  else match k.wesentlicheInteressenBeeintraechtigt with
    | .nein => .keineWesentlicheBeeintraechtigung
    | .ja => sozialBeiBeeintraechtigung k
    | .offen => .wesentlicheInteressenOffen

/-- § 105 Abs 3 Z 1 und Abs 5 als Wertung: Ein verpöntes Motiv führt zum Erfolg, wenn es glaubhaft gemacht ist (Parameter `motiv`)
    und nicht ein anderes Motiv wahrscheinlicher ist (Wertung `anderesMotivWahrscheinlicher`): ohne Motiv `nein`, mit Motiv
    die Verneinung von `anderesMotivWahrscheinlicher`.
@key p105/abs3/satz1
@key p105/abs3/z1/satz1
@key p105/abs3/z1/lita
@key p105/abs3/z1/litb
@key p105/abs3/z1/litc
@key p105/abs3/z1/litd
@key p105/abs3/z1/lite
@key p105/abs3/z1/litf
@key p105/abs3/z1/litg
@key p105/abs3/z1/lith
@key p105/abs3/z1/liti
@key p105/abs3/z1/litj
@key p105/abs3/z1/s1
@key p105/abs5/satz1
@key p105/abs5/satz2 -/
def motivErfolgreich (k : Kuendigung) : Grundlagen.Wertung.Wertung :=
  match k.motiv with
  | none => .nein
  | some _ => Grundlagen.Wertung.Wertung.nicht k.anderesMotivWahrscheinlicher

/-- Ausgang der Anfechtung. `ohneErfolgImModell` heißt nicht, dass die Kündigung rechtmäßig ist,
    sondern nur, dass hier weder ein verpöntes Motiv noch Sozialwidrigkeit festgestellt ist. -/
inductive Ausgang where
  | unwirksamWegenMotiv (m : Motiv)
  | unwirksamWegenSozialwidrigkeit
  | ohneErfolgImModell (grund : Sozial)
  /-- Kein verpöntes Motiv steht fest, und ob die Kündigung sozialwidrig ist, hängt an mindestens einer offenen Wertung
      (`wesentlicheInteressenBeeintraechtigt`, `personRechtfertigt`, `betriebRechtfertigt`, `sozialvergleichHaerter`; AP 209c):
      mit der einen Entscheidung wäre sie unwirksam, mit der anderen ohne Erfolg. -/
  | sozialwidrigkeitOffen
  /-- Ein verpöntes Motiv ist glaubhaft gemacht (`m`), aber ob ein anderes Motiv wahrscheinlicher ist
      (`anderesMotivWahrscheinlicher`, Abs 5 Satz 2), ist `offen` (AP 209c Gruppe 7): ob die Anfechtung wegen des Motivs Erfolg hat,
      steht nicht fest (auch wenn die Kündigung wegen Sozialwidrigkeit unwirksam wäre, wäre dann nur der Grund ein anderer: die Sicht
      `unwirksamW` sagt dort `ja`). -/
  | motivOffen (m : Motiv)
  deriving DecidableEq, Repr

/-- § 105 Abs 3 Z 2 und Abs 7 als Wertung: Die Kündigung ist sozialwidrig (und damit unwirksam), wenn die Wartezeit erfüllt ist, der
    Betriebsrat nicht zugestimmt hat (Tatsachen), wesentliche Interessen beeinträchtigt sind und der Betriebsinhaber die Kündigung
    nicht rechtfertigt (`rechtfertigungW`). Jede der vier Wertungen kommt genau einmal vor (read-once): `nein` schlägt `offen`. -/
def sozialwidrigW (k : Kuendigung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool (decide (6 ≤ k.monateImBetrieb) && !decide (k.brStellung = .zustimmung)))
    (Grundlagen.Wertung.Wertung.und k.wesentlicheInteressenBeeintraechtigt
      (Grundlagen.Wertung.Wertung.nicht (rechtfertigungW k)))

/-- § 105 Abs 3 Z 2 und Abs 7: Der Ausgang, wenn kein verpöntes Motiv feststeht (`sozialwidrigW`). `ja` ergibt die Unwirksamkeit
    wegen Sozialwidrigkeit, `nein` den Ausgang ohne Erfolg mit dem Grund `sozial k`, `offen` den Ausgang `sozialwidrigkeitOffen`.
    Steht schon fest, dass die Kündigung gerechtfertigt wäre, ist sie bei jeder Entscheidung der offenen Wertung nicht
    sozialwidrig: ohne Erfolg (Grund `wesentlicheInteressenOffen`). -/
def sozialAusgang (k : Kuendigung) : Ausgang :=
  match sozialwidrigW k with
  | .ja => .unwirksamWegenSozialwidrigkeit
  | .offen => .sozialwidrigkeitOffen
  | .nein => .ohneErfolgImModell (sozial k)

/-- § 105 Abs 3 und 7: Ausgang der Anfechtungsklage. Ein glaubhaft gemachtes verpöntes Motiv geht vor (Abs 3 Z 1, Abs 5), wenn
    feststeht, dass kein anderes Motiv wahrscheinlicher ist (`motivErfolgreich = ja`); ist das offen, ist der Ausgang `motivOffen`;
    sonst gilt `sozialAusgang`.
@key p105/abs7 -/
def ausgang (k : Kuendigung) : Ausgang :=
  match k.motiv with
  | none => sozialAusgang k
  | some m =>
    match motivErfolgreich k with
    | .ja => .unwirksamWegenMotiv m
    | .nein => sozialAusgang k
    | .offen => .motivOffen m

/-- Wer ficht an: der Betriebsrat auf Verlangen des Arbeitnehmers oder der Arbeitnehmer selbst. -/
inductive Anfechtender where
  | betriebsrat
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- § 105 Abs 4: Letzter Tag der Anfechtung, in Tagen ab Zugang der Kündigung (Tag 0).
    `verstaendigung` ist der Tag, an dem der Betriebsrat vom Ausspruch verständigt wurde. Betriebsrat:
    nur nach Widerspruch, eine Woche ab Verständigung. Arbeitnehmer nach Widerspruch: zwei Wochen
    nach Ablauf der Betriebsratsfrist (setzt das Verlangen an den Betriebsrat voraus, siehe
    `arbeitnehmerLetzterTag`); sonst zwei Wochen ab Zugang. `none` heißt: kein Recht. -/
def letzterTag (br : BrStellung) (wer : Anfechtender) (verstaendigung : Nat) : Option Nat :=
  match wer, br with
  | .betriebsrat, .widerspruch => some (verstaendigung + 7)
  | .betriebsrat, _ => none
  | .arbeitnehmer, .widerspruch => some (verstaendigung + 7 + 14)
  | .arbeitnehmer, _ => some 14

/-- Ist die Anfechtung am Tag `tag` (ab Zugang) noch rechtzeitig? Bei Übergabe an die Post ist `tag` der Tag der Aufgabe, nicht des
Einlangens (§ 169 ArbVG mit § 33 Abs 3 AVG, RS0052030). -/
def rechtzeitig (br : BrStellung) (wer : Anfechtender) (verstaendigung tag : Nat) : Bool :=
  match letzterTag br wer verstaendigung with
  | some e => decide (tag ≤ e)
  | none => false

/-- § 105 Abs 4 Satz 2 mit RS0133000: Letzter Tag, an dem der Arbeitnehmer selbst anfechten kann.
    Nach Widerspruch des Betriebsrats nur, wenn er den Betriebsrat zur Anfechtung verlangt hat
    (zwei Wochen nach Ablauf der Betriebsratsfrist); sonst `none`. Ohne Widerspruch zwei Wochen ab
    Zugang. -/
def arbeitnehmerLetzterTag (br : BrStellung) (verlangtVonBetriebsrat : Bool) (verstaendigung : Nat) :
    Option Nat :=
  match br with
  | .widerspruch => if verlangtVonBetriebsrat then some (verstaendigung + 7 + 14) else none
  | _ => some 14

/-- § 107: Betrieb ohne Betriebsrat, obwohl einer zu errichten wäre: Der Arbeitnehmer ficht binnen
    zwei Wochen nach Zugang selbst an (Tage ab Zugang). -/
def letzterTagOhneBetriebsrat : Nat := 14

/-- § 105 Abs 2 Satz 2: Eine Kündigung ist wirksam ausgesprochen, wenn die Wochenfrist ab
    Verständigung abgelaufen ist oder der Betriebsrat schon Stellung genommen hat. -/
def kuendigungAusgesprochenWirksam (tagKuendigung verstaendigung : Nat)
    (stellungnahmeAbgegeben : Bool) : Bool :=
  decide (verstaendigung + 7 < tagKuendigung) || stellungnahmeAbgegeben

/-- Beispiele: jeder Ausgang der Sozialprüfung und der Anfechtung, und die Fristen. -/
example :
    sozial { monateImBetrieb := 5, brStellung := .keineStellungnahme } = .wartezeitNichtErfuellt ∧
    sozial { monateImBetrieb := 72, brStellung := .zustimmung, wesentlicheInteressenBeeintraechtigt := .ja }
      = .ausgeschlossenDurchZustimmung ∧
    sozial { monateImBetrieb := 72, brStellung := .widerspruch, wesentlicheInteressenBeeintraechtigt := .nein }
      = .keineWesentlicheBeeintraechtigung ∧
    sozial { monateImBetrieb := 72, brStellung := .widerspruch,
             wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .ja }
      = .gerechtfertigtDurchPerson ∧
    sozial { monateImBetrieb := 72, brStellung := .widerspruch,
             wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .nein, betriebRechtfertigt := .ja,
             sozialvergleichHaerter := .nein }
      = .gerechtfertigtDurchBetrieb ∧
    sozial { monateImBetrieb := 72, brStellung := .widerspruch,
             wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .nein, betriebRechtfertigt := .ja,
             sozialvergleichHaerter := .ja } = .sozialwidrig ∧
    sozial { monateImBetrieb := 72, brStellung := .keineStellungnahme,
             wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .nein, betriebRechtfertigt := .nein }
      = .sozialwidrig ∧
    ausgang { monateImBetrieb := 72, brStellung := .zustimmung,
              motiv := some .gewerkschaftTaetigkeit, anderesMotivWahrscheinlicher := .nein }
      = .unwirksamWegenMotiv .gewerkschaftTaetigkeit ∧
    ausgang { monateImBetrieb := 72, brStellung := .zustimmung,
              motiv := some .gewerkschaftTaetigkeit, anderesMotivWahrscheinlicher := .ja }
      = .ohneErfolgImModell .ausgeschlossenDurchZustimmung ∧
    ausgang { monateImBetrieb := 72, brStellung := .keineStellungnahme,
              wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .nein, betriebRechtfertigt := .nein }
      = .unwirksamWegenSozialwidrigkeit ∧
    letzterTag .widerspruch .betriebsrat 0 = some 7 ∧
    letzterTag .widerspruch .arbeitnehmer 0 = some 21 ∧
    letzterTag .keineStellungnahme .arbeitnehmer 0 = some 14 ∧
    letzterTag .zustimmung .betriebsrat 0 = none ∧
    rechtzeitig .keineStellungnahme .arbeitnehmer 0 14 = true ∧
    rechtzeitig .keineStellungnahme .arbeitnehmer 0 15 = false ∧
    rechtzeitig .widerspruch .arbeitnehmer 0 21 = true ∧
    kuendigungAusgesprochenWirksam 5 0 false = false ∧
    kuendigungAusgesprochenWirksam 5 0 true = true ∧
    kuendigungAusgesprochenWirksam 8 0 false = true := by
  decide

/-- Befund (§ 105 Abs 6): Hat der Betriebsrat ausdrücklich zugestimmt, ist die Kündigung nie wegen
    Sozialwidrigkeit unwirksam. -/
theorem zustimmung_schliesst_sozialwidrigkeit_aus (k : Kuendigung) (h : k.brStellung = .zustimmung) :
    ausgang k ≠ .unwirksamWegenSozialwidrigkeit := by
  have hw : sozialwidrigW k = .nein := by
    unfold sozialwidrigW
    simp [h, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
  unfold ausgang
  cases hm : k.motiv with
  | none => simp [sozialAusgang, hw]
  | some m =>
    cases hq : motivErfolgreich k <;> simp [sozialAusgang, hw]

/-- Befund (§ 105 Abs 3 Z 1): Ein glaubhaft gemachtes, nicht überwogenes verpöntes Motiv (ein anderes Motiv ist nicht
    wahrscheinlicher: `anderesMotivWahrscheinlicher = nein`) führt bei jeder Haltung des Betriebsrats und unabhängig von der
    Dauer zum Erfolg. -/
theorem motiv_unabhaengig_vom_betriebsrat (k : Kuendigung) (m : Motiv) (hm : k.motiv = some m)
    (h : k.anderesMotivWahrscheinlicher = .nein) : ausgang k = .unwirksamWegenMotiv m := by
  simp [ausgang, motivErfolgreich, hm, h, Grundlagen.Wertung.Wertung.nicht]

/-- Befund (§ 105 Abs 3 Z 2): Wer weniger als sechs Monate im Betrieb ist, kann nicht wegen
    Sozialwidrigkeit anfechten. -/
theorem wartezeit_sechs_monate (k : Kuendigung) (h : k.monateImBetrieb < 6) :
    ausgang k ≠ .unwirksamWegenSozialwidrigkeit := by
  have hw : sozialwidrigW k = .nein := by
    unfold sozialwidrigW
    have : ¬ 6 ≤ k.monateImBetrieb := by omega
    simp [this, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
  unfold ausgang
  cases hm : k.motiv with
  | none => simp [sozialAusgang, hw]
  | some m =>
    cases hq : motivErfolgreich k <;> simp [sozialAusgang, hw]

/-- Befund (§ 105 Abs 4 Satz 4): Hat der Betriebsrat nicht widersprochen, ist der Sozialvergleich für
    das Ergebnis ohne Bedeutung (gleich, wie er ausfällt, auch wenn er offen ist). -/
theorem sozialvergleich_nur_nach_widerspruch (k : Kuendigung) (w : Grundlagen.Wertung.Wertung)
    (h : k.brStellung ≠ .widerspruch) :
    sozial { k with sozialvergleichHaerter := w } = sozial k := by
  simp [sozial, sozialBeiBeeintraechtigung, rechtfertigungW, Kuendigung.betriebW, h,
    Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.nicht]

/-- Befund (§ 105 Abs 4): Ohne Widerspruch (Schweigen oder Zustimmung) hat der Arbeitnehmer zwei
    Wochen ab Zugang. -/
theorem frist_ohne_widerspruch_zwei_wochen (br : BrStellung) (h : br ≠ .widerspruch) (v : Nat) :
    letzterTag br .arbeitnehmer v = some 14 := by
  cases br <;> simp_all [letzterTag]

/-- Befund (§ 105 Abs 4): Die Frist des Arbeitnehmers läuft nach einem Widerspruch nie kürzer als
    ohne Widerspruch; bei Verständigung am Tag des Zugangs sind es 21 gegen 14 Tage. -/
theorem frist_mit_widerspruch_laenger (v : Nat) :
    ∃ e, letzterTag .widerspruch .arbeitnehmer v = some e ∧ 14 ≤ e := by
  exact ⟨v + 7 + 14, rfl, by omega⟩

/-- RS0133000: Nach Widerspruch ohne Verlangen hat der Arbeitnehmer kein Anfechtungsrecht. -/
theorem ohne_verlangen_kein_recht (v : Nat) :
    arbeitnehmerLetzterTag .widerspruch false v = none := rfl

/-- Mit Verlangen gilt die Frist von `letzterTag`. -/
theorem mit_verlangen_wie_letzterTag (br : BrStellung) (v : Nat) :
    arbeitnehmerLetzterTag br true v = letzterTag br .arbeitnehmer v := by
  cases br <;> simp [arbeitnehmerLetzterTag, letzterTag]

/-- Befund (§ 105 Abs 2 Satz 2): Eine Kündigung innerhalb der Wochenfrist ist unwirksam, wenn der
    Betriebsrat noch nicht Stellung genommen hat. -/
theorem kuendigung_vor_ablauf_unwirksam (t v : Nat) (h : t ≤ v + 7) :
    kuendigungAusgesprochenWirksam t v false = false := by
  simp [kuendigungAusgesprochenWirksam]
  omega

/-! ## Offene Wertungen: Verhaltenserhalt, Monotonie, Exaktheit (AP 209c, Gruppe 7) -/

open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt Vollstaendig entscheideWertung entscheideWertung_verfeinert
  entscheideWertung_und entscheideWertung_oder entscheideWertung_nicht entscheideWertung_ofBool)

/-- Hilfssatz: `sozial` bei nicht erfüllter Wartezeit. -/
theorem sozial_wartezeit (k : Kuendigung) (h : k.monateImBetrieb < 6) : sozial k = .wartezeitNichtErfuellt := by
  simp [sozial, h]

/-- Hilfssatz: `sozial` bei Zustimmung des Betriebsrats. -/
theorem sozial_zustimmung (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : k.brStellung = .zustimmung) :
    sozial k = .ausgeschlossenDurchZustimmung := by
  simp [sozial, h1, h2]

/-- Hilfssatz: `sozial` bei verneinter Wertung. -/
theorem sozial_nein (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .nein) : sozial k = .keineWesentlicheBeeintraechtigung := by
  simp [sozial, h1, h2, hw]

/-- Hilfssatz: `sozial` bei bejahter Wertung. -/
theorem sozial_ja (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .ja) : sozial k = sozialBeiBeeintraechtigung k := by
  simp [sozial, h1, h2, hw]

/-- Hilfssatz: `sozial` bei offener Wertung. -/
theorem sozial_offen (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .offen) : sozial k = .wesentlicheInteressenOffen := by
  simp [sozial, h1, h2, hw]

/-- **Satz (Verhalten wie bisher, `sozial`):** Sind die vier Wertungen (wesentliche Interessen, Rechtfertigung durch Person und
    Betrieb, Härtevergleich) entschieden (`ja` oder `nein`), rechnet `sozial` wie die frühere Bool-Fassung (`ja` als `true`). -/
theorem sozial_wie_bisher (k : Kuendigung) (h : k.wesentlicheInteressenBeeintraechtigt ≠ .offen)
    (hp : k.personRechtfertigt ≠ .offen) (hb : k.betriebRechtfertigt ≠ .offen) (hh : k.sozialvergleichHaerter ≠ .offen) :
    sozial k =
      if k.monateImBetrieb < 6 then .wartezeitNichtErfuellt
      else if k.brStellung = .zustimmung then .ausgeschlossenDurchZustimmung
      else if !decide (k.wesentlicheInteressenBeeintraechtigt = .ja) then .keineWesentlicheBeeintraechtigung
      else if decide (k.personRechtfertigt = .ja) then .gerechtfertigtDurchPerson
      else if decide (k.betriebRechtfertigt = .ja) &&
          !(decide (k.brStellung = .widerspruch) && decide (k.sozialvergleichHaerter = .ja))
      then .gerechtfertigtDurchBetrieb
      else .sozialwidrig := by
  by_cases h1 : k.monateImBetrieb < 6
  · simp [sozial, h1]
  by_cases h2 : k.brStellung = .zustimmung
  · simp [sozial, h1, h2]
  unfold sozial sozialBeiBeeintraechtigung rechtfertigungW Kuendigung.betriebW
  simp only [h1, h2, ↓reduceIte]
  cases hw : k.wesentlicheInteressenBeeintraechtigt <;> cases hP : k.personRechtfertigt <;>
    cases hB : k.betriebRechtfertigt <;> cases hH : k.sozialvergleichHaerter <;> cases hs : k.brStellung <;>
    simp_all [Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- **Satz (Verhalten wie bisher, `sozialwidrigW`):** Sind die vier Wertungen entschieden, ist `sozialwidrigW` entschieden und
    genau dann `ja`, wenn `sozial` sozialwidrig ist. -/
theorem sozialwidrigW_wie_bisher (k : Kuendigung) (h : k.wesentlicheInteressenBeeintraechtigt ≠ .offen)
    (hp : k.personRechtfertigt ≠ .offen) (hb : k.betriebRechtfertigt ≠ .offen) (hh : k.sozialvergleichHaerter ≠ .offen) :
    sozialwidrigW k = Wertung.ofBool (decide (sozial k = .sozialwidrig)) := by
  by_cases h1 : k.monateImBetrieb < 6
  · have h1' : ¬ 6 ≤ k.monateImBetrieb := by omega
    simp [sozialwidrigW, sozial, h1, h1', Wertung.ofBool, Wertung.und]
  have h1' : 6 ≤ k.monateImBetrieb := by omega
  by_cases h2 : k.brStellung = .zustimmung
  · simp [sozialwidrigW, sozial, h1, h1', h2, Wertung.ofBool, Wertung.und]
  unfold sozialwidrigW sozial sozialBeiBeeintraechtigung rechtfertigungW Kuendigung.betriebW
  simp only [h1, h1', h2, ↓reduceIte, decide_true, decide_false, Bool.not_false, Bool.and_true]
  cases hw : k.wesentlicheInteressenBeeintraechtigt <;> cases hP : k.personRechtfertigt <;>
    cases hB : k.betriebRechtfertigt <;> cases hH : k.sozialvergleichHaerter <;> cases hs : k.brStellung <;>
    simp_all [Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- **Satz (Verhalten wie bisher, `sozialAusgang`):** Sind die vier Wertungen entschieden, rechnet `sozialAusgang` wie die frühere
    Fassung: sozialwidrig ist unwirksam, alles andere ohne Erfolg (mit dem Grund `sozial k`). -/
theorem sozialAusgang_wie_bisher (k : Kuendigung) (h : k.wesentlicheInteressenBeeintraechtigt ≠ .offen)
    (hp : k.personRechtfertigt ≠ .offen) (hb : k.betriebRechtfertigt ≠ .offen) (hh : k.sozialvergleichHaerter ≠ .offen) :
    sozialAusgang k = if sozial k = .sozialwidrig then .unwirksamWegenSozialwidrigkeit
      else .ohneErfolgImModell (sozial k) := by
  unfold sozialAusgang
  rw [sozialwidrigW_wie_bisher k h hp hb hh]
  by_cases hs : sozial k = .sozialwidrig <;> simp [hs, Wertung.ofBool]

/-- **Satz (Verhalten wie bisher, `ausgang`):** Sind alle fünf Wertungen entschieden, rechnet `ausgang` wie die frühere
    Fassung: Ein Motiv, das nicht von einem anderen Motiv überwogen wird, ist unwirksam; sonst `sozialwidrig` unwirksam und
    alles andere ohne Erfolg (mit dem Grund `sozial k`). -/
theorem ausgang_wie_bisher (k : Kuendigung) (h : k.wesentlicheInteressenBeeintraechtigt ≠ .offen)
    (hp : k.personRechtfertigt ≠ .offen) (hb : k.betriebRechtfertigt ≠ .offen) (hh : k.sozialvergleichHaerter ≠ .offen)
    (hA : k.anderesMotivWahrscheinlicher ≠ .offen) :
    ausgang k =
      match (if k.anderesMotivWahrscheinlicher = .ja then none else k.motiv) with
      | some m => .unwirksamWegenMotiv m
      | none => if sozial k = .sozialwidrig then .unwirksamWegenSozialwidrigkeit
                else .ohneErfolgImModell (sozial k) := by
  have hso := sozialAusgang_wie_bisher k h hp hb hh
  unfold ausgang
  cases hm : k.motiv with
  | none => simp [hso]
  | some m =>
    cases hq : k.anderesMotivWahrscheinlicher with
    | offen => exact absurd hq hA
    | ja => simp [motivErfolgreich, hm, hq, Wertung.nicht, hso]
    | nein => simp [motivErfolgreich, hm, hq, Wertung.nicht]

/-- Die Kündigung als Eingabe: `k'` verfeinert `k`, wenn die Tatsachen (Monate, Haltung des Betriebsrats, Motiv) gleich bleiben und
    die fünf Wertungen (`anderesMotivWahrscheinlicher`, `wesentlicheInteressenBeeintraechtigt`, `personRechtfertigt`,
    `betriebRechtfertigt`, `sozialvergleichHaerter`) im Sinn von `Grundlagen.Wertung.Wertung.Verfeinert` verfeinert werden. -/
def Kuendigung.Verfeinert (k k' : Kuendigung) : Prop :=
  k'.monateImBetrieb = k.monateImBetrieb ∧ k'.brStellung = k.brStellung ∧ k'.motiv = k.motiv ∧
  Wertung.Verfeinert k.anderesMotivWahrscheinlicher k'.anderesMotivWahrscheinlicher ∧
  Wertung.Verfeinert k.wesentlicheInteressenBeeintraechtigt k'.wesentlicheInteressenBeeintraechtigt ∧
  Wertung.Verfeinert k.personRechtfertigt k'.personRechtfertigt ∧
  Wertung.Verfeinert k.betriebRechtfertigt k'.betriebRechtfertigt ∧
  Wertung.Verfeinert k.sozialvergleichHaerter k'.sozialvergleichHaerter

/-- Die Kündigung als Eingabe (Schnittstelle `Grundlagen.WertungSchnittstelle`); entschieden heißt: keine der fünf Wertungen
    ist `offen`. -/
instance : Verfeinerbar Kuendigung :=
  ⟨Kuendigung.Verfeinert,
   fun k => k.anderesMotivWahrscheinlicher ≠ .offen ∧ k.wesentlicheInteressenBeeintraechtigt ≠ .offen ∧
     k.personRechtfertigt ≠ .offen ∧ k.betriebRechtfertigt ≠ .offen ∧ k.sozialvergleichHaerter ≠ .offen⟩

/-- `Sozial` hat drei Offen-Ausgänge: `wesentlicheInteressenOffen`, `rechtfertigungOffen` und `gerechtfertigtGrundOffen`. -/
def Sozial.IstOffen : Sozial → Prop
  | .wesentlicheInteressenOffen => True
  | .rechtfertigungOffen => True
  | .gerechtfertigtGrundOffen => True
  | _ => False

/-- `Sozial` als flacher Ergebnistyp mit drei Offen-Ausgängen: Ein offener Ausgang wird durch jeden verfeinert, ein entschiedener
    nur durch sich selbst. -/
instance : Verfeinerbar Sozial := ⟨fun a b => a.IstOffen ∨ a = b, fun a => ¬ a.IstOffen⟩

/-- Die Ausgänge `sozialwidrigkeitOffen` und `motivOffen` sind offen. -/
def Ausgang.IstOffen : Ausgang → Prop
  | .sozialwidrigkeitOffen => True
  | .motivOffen _ => True
  | _ => False

/-- Zwei Ausgänge sind gleich bis auf den Grund einer Erfolglosigkeit: gleicher Konstruktor, bei `unwirksamWegenMotiv` und
    `motivOffen` gleiches Motiv, bei `ohneErfolgImModell` beliebiger Grund. -/
def Ausgang.GleichBisAufGrund : Ausgang → Ausgang → Prop
  | .unwirksamWegenMotiv m, .unwirksamWegenMotiv m' => m = m'
  | .unwirksamWegenSozialwidrigkeit, .unwirksamWegenSozialwidrigkeit => True
  | .ohneErfolgImModell _, .ohneErfolgImModell _ => True
  | .sozialwidrigkeitOffen, .sozialwidrigkeitOffen => True
  | .motivOffen m, .motivOffen m' => m = m'
  | _, _ => False

/-- **Satz:** `Ausgang.GleichBisAufGrund` ist reflexiv. -/
theorem Ausgang.gleichBisAufGrund_refl (a : Ausgang) : a.GleichBisAufGrund a := by
  cases a <;> simp [Ausgang.GleichBisAufGrund]

/-- Der Ausgang: offen sind `sozialwidrigkeitOffen` und `motivOffen`; ein offener Ausgang wird durch jeden verfeinert, ein
    entschiedener nur durch einen gleichen bis auf den Grund einer Erfolglosigkeit (`Ausgang.GleichBisAufGrund`): Steht fest,
    dass die Kündigung gerechtfertigt wäre, ändert die Entscheidung der Wertungen nur den Grund. -/
instance : Verfeinerbar Ausgang := ⟨fun a b => a.IstOffen ∨ a.GleichBisAufGrund b, fun a => ¬ a.IstOffen⟩

/-- Hilfssatz: Eine entschiedene Wertung bleibt bei jeder Verfeinerung gleich. -/
private theorem verf_gleich {a b : Wertung} (h : Wertung.Verfeinert a b) (ha : a ≠ .offen) : b = a :=
  (Wertung.gleich_wenn_bestimmt h ha).symm

/-- **Satz (Monotonie, `Kuendigung.betriebW`):** Entscheidet man die Wertungen, verfeinert sich die Rechtfertigung durch den Betrieb. -/
theorem Kuendigung.betriebW_mono {k k' : Kuendigung} (h : k.Verfeinert k') :
    Wertung.Verfeinert k.betriebW k'.betriebW := by
  obtain ⟨_, hb, _, _, _, _, hB, hH⟩ := h
  unfold Kuendigung.betriebW
  rw [hb]
  exact Wertung.und_mono hB (Wertung.nicht_mono (Wertung.und_mono (Wertung.verfeinert_refl _) hH))

/-- **Satz (Monotonie, `rechtfertigungW`):** Entscheidet man die Wertungen, verfeinert sich die Rechtfertigung. -/
theorem rechtfertigungW_mono {k k' : Kuendigung} (h : k.Verfeinert k') :
    Wertung.Verfeinert (rechtfertigungW k) (rechtfertigungW k') := by
  have hbw := Kuendigung.betriebW_mono h
  obtain ⟨_, _, _, _, _, hP, _, _⟩ := h
  exact Wertung.oder_mono hP hbw

/-- **Satz (Monotonie, `sozialwidrigW`):** Entscheidet man die Wertungen, verfeinert sich die Sozialwidrigkeit. -/
theorem sozialwidrigW_mono {k k' : Kuendigung} (h : k.Verfeinert k') :
    Wertung.Verfeinert (sozialwidrigW k) (sozialwidrigW k') := by
  have hr := rechtfertigungW_mono h
  obtain ⟨hm, hb, _, _, hW, _, _, _⟩ := h
  unfold sozialwidrigW
  rw [hm, hb]
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono hW (Wertung.nicht_mono hr))

/-- **Satz (Monotonie, `sozialwidrigW`, Schnittstelle).** -/
theorem sozialwidrigW_monoton : Monoton sozialwidrigW := fun _ _ h => sozialwidrigW_mono h

/-- Entscheidet alle Wertungen der Sozialprüfung in Richtung `pos` (`entscheideWertung`): die Sozialwidrigkeit und die
    wesentlichen Interessen und den Härtevergleich in Richtung `pos`, die Rechtfertigung durch Person und Betrieb (unter
    „nicht“) in die Gegenrichtung. Das Motiv (`anderesMotivWahrscheinlicher`) bleibt, wie es ist. -/
def Kuendigung.entscheide (pos : Bool) (k : Kuendigung) : Kuendigung :=
  { k with
    wesentlicheInteressenBeeintraechtigt := entscheideWertung k.wesentlicheInteressenBeeintraechtigt (Wertung.ofBool pos)
    personRechtfertigt := entscheideWertung k.personRechtfertigt (Wertung.ofBool (!pos))
    betriebRechtfertigt := entscheideWertung k.betriebRechtfertigt (Wertung.ofBool (!pos))
    sozialvergleichHaerter := entscheideWertung k.sozialvergleichHaerter (Wertung.ofBool pos) }

/-- `Kuendigung.entscheide` verfeinert die Kündigung. -/
theorem Kuendigung.entscheide_verfeinert (pos : Bool) (k : Kuendigung) : k.Verfeinert (k.entscheide pos) :=
  ⟨rfl, rfl, rfl, Wertung.verfeinert_refl _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
    entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩

/-- **Satz (read-once):** Das Entscheiden aller Wertungen in Richtung `pos` entscheidet `sozialwidrigW` in Richtung `pos`
    (`entscheideWertung`): Jede der vier Wertungen kommt in `sozialwidrigW` genau einmal vor. -/
theorem sozialwidrigW_entscheide (pos : Bool) (k : Kuendigung) :
    sozialwidrigW (k.entscheide pos) = entscheideWertung (sozialwidrigW k) (Wertung.ofBool pos) := by
  unfold sozialwidrigW rechtfertigungW Kuendigung.betriebW Kuendigung.entscheide
  dsimp only
  simp only [entscheideWertung_und, entscheideWertung_oder, entscheideWertung_nicht, entscheideWertung_ofBool,
    Bool.not_not]

/-- **Satz (Exaktheit, `sozialwidrigW`, AP 209c Gruppe 7):** Ist die Sozialwidrigkeit offen, gibt es zwei Verfeinerungen der
    vier Wertungen, die sie zu `ja` und zu `nein` entscheiden (`Grundlagen.WertungSchnittstelle.Exakt.entscheide`). -/
theorem sozialwidrigW_exakt : Exakt sozialwidrigW :=
  Grundlagen.WertungSchnittstelle.Exakt.entscheide Kuendigung.entscheide Kuendigung.entscheide_verfeinert
    sozialwidrigW_entscheide

/-- **Satz (Monotonie und Exaktheit, `sozialwidrigW`, Schnittstelle):** Die Sozialwidrigkeit ist offen genau dann, wenn zwei
    Verfeinerungen der Wertungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem sozialwidrigW_monoton_exakt : Monoton sozialwidrigW ∧ Exakt sozialwidrigW :=
  ⟨sozialwidrigW_monoton, sozialwidrigW_exakt⟩

/-- **Satz (Vollständigkeit, `sozialwidrigW`):** Sind die Wertungen entschieden, ist die Sozialwidrigkeit entschieden. -/
theorem sozialwidrigW_vollstaendig : Vollstaendig sozialwidrigW := by
  rintro k ⟨_, hW, hP, hB, hH⟩
  show sozialwidrigW k ≠ .offen
  unfold sozialwidrigW rechtfertigungW Kuendigung.betriebW
  revert hW hP hB hH
  generalize (decide (6 ≤ k.monateImBetrieb) && !decide (k.brStellung = .zustimmung)) = b1
  generalize decide (k.brStellung = .widerspruch) = b2
  cases b1 <;> cases b2 <;> cases k.wesentlicheInteressenBeeintraechtigt <;> cases k.personRechtfertigt <;>
    cases k.betriebRechtfertigt <;> cases k.sozialvergleichHaerter <;>
    simp [Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- **Satz (Monotonie, `sozial`, Schnittstelle):** Entscheidet man die Wertungen, verfeinert sich das Ergebnis: Ein offener
    Ausgang darf sich entscheiden, ein entschiedener bleibt gleich. -/
theorem sozial_monoton : Monoton sozial := by
  intro k k' h
  have hr := rechtfertigungW_mono h
  obtain ⟨hm, hb, _, _, hW, hP, _, _⟩ := h
  show (sozial k).IstOffen ∨ sozial k = sozial k'
  unfold sozial
  rw [hm, hb]
  by_cases h1 : k.monateImBetrieb < 6
  · right; simp [h1]
  by_cases h2 : k.brStellung = .zustimmung
  · right; simp [h1, h2]
  cases hw : k.wesentlicheInteressenBeeintraechtigt with
  | offen => left; simp [h1, h2, Sozial.IstOffen]
  | nein =>
    have hw' := verf_gleich hW (by simp [hw])
    right; simp [h1, h2, hw, hw']
  | ja =>
    have hw' := verf_gleich hW (by simp [hw])
    simp only [h1, h2, hw, hw', ↓reduceIte]
    unfold sozialBeiBeeintraechtigung
    cases hR : rechtfertigungW k with
    | offen => left; simp [Sozial.IstOffen]
    | nein =>
      have hR' := verf_gleich hr (by simp [hR])
      right; simp [hR, hR']
    | ja =>
      have hR' := verf_gleich hr (by simp [hR])
      cases hP0 : k.personRechtfertigt with
      | offen => left; simp [Sozial.IstOffen]
      | ja =>
        have hP' := verf_gleich hP (by simp [hP0])
        right; simp [hR, hR', hP0, hP']
      | nein =>
        have hP' := verf_gleich hP (by simp [hP0])
        right; simp [hR, hR', hP0, hP']

/-- Hilfssatz zu `sozial_exakt`: Ist `sozial` offen (Wartezeit erfüllt), liefern die beiden Entscheidungen der Wertungen
    (`Kuendigung.entscheide true` und `false`) zwei verschiedene, entschiedene Gründe. Fallunterscheidung über die vier
    Wertungen und die Haltung des Betriebsrats. -/
theorem sozial_exakt_kern (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (ho : (sozial k).IstOffen) :
    ¬ (sozial (k.entscheide true)).IstOffen ∧ ¬ (sozial (k.entscheide false)).IstOffen ∧
      sozial (k.entscheide true) ≠ sozial (k.entscheide false) := by
  cases hw : k.wesentlicheInteressenBeeintraechtigt <;> cases hP : k.personRechtfertigt <;>
    cases hB : k.betriebRechtfertigt <;> cases hH : k.sozialvergleichHaerter <;> cases hs : k.brStellung <;>
    first
    | (exfalso; simp [sozial, sozialBeiBeeintraechtigung, rechtfertigungW, Kuendigung.betriebW, h1, hw, hP, hB, hH, hs,
        Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool, Sozial.IstOffen] at ho; done)
    | simp [sozial, sozialBeiBeeintraechtigung, rechtfertigungW, Kuendigung.betriebW, Kuendigung.entscheide, h1, hw, hP, hB,
        hH, hs, entscheideWertung, Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool, Sozial.IstOffen]

/-- **Satz (Exaktheit, `sozial`, Schnittstelle, Nachtrag des Reviews zu AP 209c Gruppe 7):** Ist `sozial` offen, gibt es zwei
    Verfeinerungen der Wertungen (`Kuendigung.entscheide`: wesentliche Interessen und Härtevergleich in eine Richtung,
    Rechtfertigung durch Person und Betrieb in die andere) mit entschiedenen, verschiedenen Gründen. Das ist die frühere
    Aussage `sozial_exakt` für alle drei Offen-Ausgänge von `Sozial`. -/
theorem sozial_exakt : Exakt sozial := by
  intro k ho
  have ho' : (sozial k).IstOffen := Classical.not_not.mp ho
  by_cases h1 : k.monateImBetrieb < 6
  · simp [sozial, h1, Sozial.IstOffen] at ho'
  obtain ⟨a, b, c⟩ := sozial_exakt_kern k h1 ho'
  exact ⟨k.entscheide true, k.entscheide false, Kuendigung.entscheide_verfeinert _ _,
    Kuendigung.entscheide_verfeinert _ _, a, b, fun h => by
      rcases h with h | h
      · exact a h
      · exact c h⟩

/-- **Satz (Monotonie und Exaktheit, `sozial`, Schnittstelle).** -/
theorem sozial_monoton_exakt : Monoton sozial ∧ Exakt sozial := ⟨sozial_monoton, sozial_exakt⟩

/-- **Satz (Monotonie, `sozialAusgang`):** Entscheidet man die Wertungen, verfeinert sich der Ausgang bei fehlendem Motiv. -/
theorem sozialAusgang_mono {k k' : Kuendigung} (h : k.Verfeinert k') :
    (sozialAusgang k).IstOffen ∨ (sozialAusgang k).GleichBisAufGrund (sozialAusgang k') := by
  have hm := sozialwidrigW_mono h
  unfold sozialAusgang
  cases hs : sozialwidrigW k with
  | offen => left; simp [Ausgang.IstOffen]
  | ja =>
    have hs' := verf_gleich hm (by simp [hs])
    right; simp [hs, hs', Ausgang.GleichBisAufGrund]
  | nein =>
    have hs' := verf_gleich hm (by simp [hs])
    right; simp [hs, hs', Ausgang.GleichBisAufGrund]

/-- **Satz (Monotonie, `ausgang`, Schnittstelle):** Entscheidet man die Wertungen, verfeinert sich der Ausgang: ein offener
    Ausgang darf sich entscheiden, ein entschiedener bleibt gleich bis auf den Grund einer Erfolglosigkeit. -/
theorem ausgang_monoton : Monoton ausgang := by
  intro k k' h
  have hso := sozialAusgang_mono h
  show (ausgang k).IstOffen ∨ (ausgang k).GleichBisAufGrund (ausgang k')
  obtain ⟨_, _, hmo, hA, _, _, _, _⟩ := h
  unfold ausgang
  cases hm : k.motiv with
  | none => simpa [hmo, hm] using hso
  | some m =>
    have hmo' : k'.motiv = some m := hmo.trans hm
    cases hA0 : k.anderesMotivWahrscheinlicher with
    | offen => left; simp [motivErfolgreich, hm, hA0, Wertung.nicht, Ausgang.IstOffen]
    | nein =>
      have hA' := verf_gleich hA (by simp [hA0])
      right; simp [motivErfolgreich, hm, hmo', hA0, hA', Wertung.nicht, Ausgang.GleichBisAufGrund]
    | ja =>
      have hA' := verf_gleich hA (by simp [hA0])
      simpa [motivErfolgreich, hm, hmo', hA0, hA', Wertung.nicht] using hso

/-- Hilfssatz: Ohne Motiv oder bei verneintem Motiv (`anderesMotivWahrscheinlicher = ja`) gilt `sozialAusgang`. -/
theorem ausgang_eq_sozialAusgang (k : Kuendigung) (h : k.motiv = none ∨ k.anderesMotivWahrscheinlicher = .ja) :
    ausgang k = sozialAusgang k := by
  unfold ausgang
  rcases h with h | h
  · simp [h]
  · cases hm : k.motiv with
    | none => rfl
    | some m => simp [motivErfolgreich, hm, h, Wertung.nicht]

/-- **Satz (Exaktheit, `ausgang`, Schnittstelle):** Ist der Ausgang offen, gibt es zwei Verfeinerungen der Wertungen mit
    entschiedenen, verschiedenen Ausgängen: Bei `sozialwidrigkeitOffen` ergibt `ja` die Unwirksamkeit wegen Sozialwidrigkeit und
    `nein` den Ausgang ohne Erfolg; bei `motivOffen` ergibt ein verneintes ‚anderes Motiv wahrscheinlicher‘ die Unwirksamkeit
    wegen des Motivs, ein bejahtes (mit entschiedenen übrigen Wertungen) einen Ausgang nach Sozialwidrigkeit. -/
theorem ausgang_exakt : Exakt ausgang := by
  intro k ho
  have ho' : (ausgang k).IstOffen := Classical.not_not.mp ho
  -- Fall: kein Motiv oder Motiv überwogen: `sozialAusgang`
  have fall_sozial : (k.motiv = none ∨ k.anderesMotivWahrscheinlicher = .ja) →
      ∃ a1 a2 : Kuendigung, k.Verfeinert a1 ∧ k.Verfeinert a2 ∧ ¬ (ausgang a1).IstOffen ∧ ¬ (ausgang a2).IstOffen ∧
        ¬ ((ausgang a1).IstOffen ∨ (ausgang a1).GleichBisAufGrund (ausgang a2)) := by
    intro hc
    rw [ausgang_eq_sozialAusgang k hc] at ho'
    have hs : sozialwidrigW k = .offen := by
      unfold sozialAusgang at ho'
      cases hsw : sozialwidrigW k <;> simp_all [Ausgang.IstOffen]
    have hc' : ∀ pos, (k.entscheide pos).motiv = none ∨ (k.entscheide pos).anderesMotivWahrscheinlicher = .ja :=
      fun pos => hc
    refine ⟨k.entscheide true, k.entscheide false, Kuendigung.entscheide_verfeinert _ _,
      Kuendigung.entscheide_verfeinert _ _, ?_, ?_, ?_⟩
    · rw [ausgang_eq_sozialAusgang _ (hc' true)]
      unfold sozialAusgang
      rw [sozialwidrigW_entscheide, hs]
      simp [entscheideWertung, Wertung.ofBool, Ausgang.IstOffen]
    · rw [ausgang_eq_sozialAusgang _ (hc' false)]
      unfold sozialAusgang
      rw [sozialwidrigW_entscheide, hs]
      simp [entscheideWertung, Wertung.ofBool, Ausgang.IstOffen]
    · rw [ausgang_eq_sozialAusgang _ (hc' true), ausgang_eq_sozialAusgang _ (hc' false)]
      unfold sozialAusgang
      rw [sozialwidrigW_entscheide, sozialwidrigW_entscheide, hs]
      simp [entscheideWertung, Wertung.ofBool, Ausgang.IstOffen, Ausgang.GleichBisAufGrund]
  cases hm : k.motiv with
  | none => exact fall_sozial (Or.inl hm)
  | some m =>
    cases hA : k.anderesMotivWahrscheinlicher with
    | ja => exact fall_sozial (Or.inr hA)
    | nein => simp [ausgang, motivErfolgreich, hm, hA, Wertung.nicht, Ausgang.IstOffen] at ho'
    | offen =>
      let k1 : Kuendigung := { k with anderesMotivWahrscheinlicher := .nein }
      let k2 : Kuendigung :=
        { k with
          anderesMotivWahrscheinlicher := .ja
          wesentlicheInteressenBeeintraechtigt := entscheideWertung k.wesentlicheInteressenBeeintraechtigt .nein
          personRechtfertigt := entscheideWertung k.personRechtfertigt .nein
          betriebRechtfertigt := entscheideWertung k.betriebRechtfertigt .nein
          sozialvergleichHaerter := entscheideWertung k.sozialvergleichHaerter .nein }
      have hne : ∀ w : Wertung, entscheideWertung w .nein ≠ .offen :=
        fun w => Grundlagen.WertungSchnittstelle.entscheideWertung_ne_offen w .nein (by decide)
      have hv2 : sozialwidrigW k2 ≠ .offen :=
        sozialwidrigW_vollstaendig k2 ⟨by simp [k2], hne _, hne _, hne _, hne _⟩
      have a1 : ausgang k1 = .unwirksamWegenMotiv m := by
        simp [k1, ausgang, motivErfolgreich, hm, Wertung.nicht]
      have a2 : ausgang k2 = sozialAusgang k2 := by
        simp [k2, ausgang, motivErfolgreich, hm, Wertung.nicht]
      refine ⟨k1, k2, ⟨rfl, rfl, rfl, by rw [hA]; exact Wertung.offen_verfeinert _, Wertung.verfeinert_refl _,
        Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩,
        ⟨rfl, rfl, rfl, by rw [hA]; exact Wertung.offen_verfeinert _, entscheideWertung_verfeinert _ _,
        entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩, ?_, ?_, ?_⟩
      · show ¬ (ausgang k1).IstOffen
        rw [a1]; simp [Ausgang.IstOffen]
      · show ¬ (ausgang k2).IstOffen
        rw [a2]; unfold sozialAusgang
        cases hsw : sozialwidrigW k2 <;> simp_all [Ausgang.IstOffen]
      · show ¬ ((ausgang k1).IstOffen ∨ (ausgang k1).GleichBisAufGrund (ausgang k2))
        rw [a1, a2]; unfold sozialAusgang
        cases hsw : sozialwidrigW k2 <;> simp_all [Ausgang.IstOffen, Ausgang.GleichBisAufGrund]

/-- **Satz (Monotonie und Exaktheit, `ausgang`, Schnittstelle).** -/
theorem ausgang_monoton_exakt : Monoton ausgang ∧ Exakt ausgang := ⟨ausgang_monoton, ausgang_exakt⟩

/-- **Satz (Vollständigkeit, `ausgang`):** Sind alle fünf Wertungen entschieden, ist der Ausgang entschieden. -/
theorem ausgang_vollstaendig : Vollstaendig ausgang := by
  intro k hk
  obtain ⟨hA, hW, hP, hB, hH⟩ := hk
  have hv : sozialwidrigW k ≠ .offen := sozialwidrigW_vollstaendig k ⟨hA, hW, hP, hB, hH⟩
  show ¬ (ausgang k).IstOffen
  have hs : ¬ (sozialAusgang k).IstOffen := by
    unfold sozialAusgang
    cases hsw : sozialwidrigW k <;> simp_all [Ausgang.IstOffen]
  unfold ausgang
  cases hm : k.motiv with
  | none => exact hs
  | some m =>
    cases hq : k.anderesMotivWahrscheinlicher with
    | offen => exact absurd hq hA
    | ja => simp [motivErfolgreich, hm, hq, Wertung.nicht]; exact hs
    | nein => simp [motivErfolgreich, hm, hq, Wertung.nicht, Ausgang.IstOffen]

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Kuendigung` (`sozialwidrigW_vollstaendig`, `ausgang_vollstaendig`). -/
example :
    let k : Kuendigung := { monateImBetrieb := 72, brStellung := .keineStellungnahme,
                            anderesMotivWahrscheinlicher := .nein, wesentlicheInteressenBeeintraechtigt := .ja,
                            personRechtfertigt := .nein, betriebRechtfertigt := .nein,
                            sozialvergleichHaerter := .nein }
    Verfeinerbar.Entschieden k ∧ Verfeinerbar.Entschieden (sozialwidrigW k) ∧
    Verfeinerbar.Entschieden (ausgang k) := by
  have h : Verfeinerbar.Entschieden
      ({ monateImBetrieb := 72, brStellung := .keineStellungnahme,
         anderesMotivWahrscheinlicher := .nein, wesentlicheInteressenBeeintraechtigt := .ja,
         personRechtfertigt := .nein, betriebRechtfertigt := .nein,
         sozialvergleichHaerter := .nein } : Kuendigung) :=
    ⟨by decide, by decide, by decide, by decide, by decide⟩
  exact ⟨h, sozialwidrigW_vollstaendig _ h, ausgang_vollstaendig _ h⟩

/-- **Beispiel (offene Wertung, AP 209c):** Ohne Angabe der Wertungen (Voreinstellung `offen`) ist bei einem Arbeitnehmer mit
    72 Monaten im Betrieb und ohne Zustimmung des Betriebsrats die Sozialwidrigkeit offen (`wesentlicheInteressenOffen`,
    `sozialwidrigkeitOffen`); mit `ja` und ohne Rechtfertigung ist die Kündigung unwirksam, mit `nein` ohne Erfolg. Was feststeht,
    schlägt die offene Wertung: Wartezeit nicht erfüllt, Zustimmung des Betriebsrats, ein glaubhaft gemachtes verpöntes Motiv
    (ohne ein wahrscheinlicheres anderes) und eine feststehende Rechtfertigung durch den Betrieb (ohne Härtevergleich)
    entscheiden auch bei offener Wertung; mit Härtevergleich nach Abs 3c bleibt es offen. -/
theorem wesentliche_interessen_offen_beispiele :
    let k : Kuendigung := { monateImBetrieb := 72, brStellung := .keineStellungnahme }
    k.wesentlicheInteressenBeeintraechtigt = .offen ∧
    sozial k = .wesentlicheInteressenOffen ∧ ausgang k = .sozialwidrigkeitOffen ∧
    ausgang { k with wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .nein, betriebRechtfertigt := .nein }
      = .unwirksamWegenSozialwidrigkeit ∧
    ausgang { k with wesentlicheInteressenBeeintraechtigt := .nein } =
      .ohneErfolgImModell .keineWesentlicheBeeintraechtigung ∧
    sozial { k with monateImBetrieb := 5 } = .wartezeitNichtErfuellt ∧
    sozial { k with brStellung := .zustimmung } = .ausgeschlossenDurchZustimmung ∧
    ausgang { k with motiv := some .gewerkschaftTaetigkeit, anderesMotivWahrscheinlicher := .nein } =
      .unwirksamWegenMotiv .gewerkschaftTaetigkeit ∧
    ausgang { k with betriebRechtfertigt := .ja } = .ohneErfolgImModell .wesentlicheInteressenOffen ∧
    ausgang { k with personRechtfertigt := .ja } = .ohneErfolgImModell .wesentlicheInteressenOffen ∧
    ausgang { k with betriebRechtfertigt := .ja, brStellung := .widerspruch, sozialvergleichHaerter := .ja } =
      .sozialwidrigkeitOffen := by
  decide

/-- **Beispiel (offene Rechtfertigung, offenes anderes Motiv, AP 209c Gruppe 7):** Sind die wesentlichen Interessen beeinträchtigt
    (`ja`), aber Person, Betrieb und Härtevergleich offen, ist die Sozialwidrigkeit offen (`rechtfertigungOffen`,
    `sozialwidrigkeitOffen`); jede der Wertungen entscheidet es: Rechtfertigt die Person (`ja`), ist die Kündigung gerechtfertigt
    (ohne Erfolg), gleich wie Betrieb und Härtevergleich ausfallen; sind Person und Betrieb `nein`, ist sie sozialwidrig. Rechtfertigt
    der Betrieb (`ja`) und ist die Person offen, steht die Rechtfertigung fest, nur der Grund ist offen
    (`gerechtfertigtGrundOffen`, ohne Erfolg). Nach Widerspruch des Betriebsrats kann ein offener Härtevergleich die Rechtfertigung
    durch den Betrieb offen halten, ohne Widerspruch zählt er nicht. Ein glaubhaft gemachtes Motiv ist bei offenem
    ‚anderes Motiv wahrscheinlicher‘ offen (`motivOffen`), mit `nein` unwirksam, mit `ja` zählt die Sozialprüfung; ohne Motiv
    ist `anderesMotivWahrscheinlicher` ohne Bedeutung. -/
theorem rechtfertigung_offen_beispiele :
    let k : Kuendigung := { monateImBetrieb := 72, brStellung := .keineStellungnahme,
                            wesentlicheInteressenBeeintraechtigt := .ja }
    sozial k = .rechtfertigungOffen ∧ ausgang k = .sozialwidrigkeitOffen ∧
    ausgang { k with personRechtfertigt := .ja } = .ohneErfolgImModell .gerechtfertigtDurchPerson ∧
    ausgang { k with personRechtfertigt := .nein, betriebRechtfertigt := .nein } = .unwirksamWegenSozialwidrigkeit ∧
    sozial { k with personRechtfertigt := .nein, betriebRechtfertigt := .ja } = .gerechtfertigtDurchBetrieb ∧
    sozial { k with betriebRechtfertigt := .ja } = .gerechtfertigtGrundOffen ∧
    ausgang { k with betriebRechtfertigt := .ja } = .ohneErfolgImModell .gerechtfertigtGrundOffen ∧
    sozial { k with personRechtfertigt := .nein, betriebRechtfertigt := .ja, brStellung := .widerspruch } =
      .rechtfertigungOffen ∧
    sozial { k with personRechtfertigt := .nein, betriebRechtfertigt := .ja, brStellung := .widerspruch,
                    sozialvergleichHaerter := .nein } = .gerechtfertigtDurchBetrieb ∧
    sozial { k with personRechtfertigt := .nein, betriebRechtfertigt := .ja, brStellung := .widerspruch,
                    sozialvergleichHaerter := .ja } = .sozialwidrig ∧
    ausgang { k with motiv := some .sprecher } = .motivOffen .sprecher ∧
    ausgang { k with motiv := some .sprecher, anderesMotivWahrscheinlicher := .nein } = .unwirksamWegenMotiv .sprecher ∧
    ausgang { k with motiv := some .sprecher, anderesMotivWahrscheinlicher := .ja } = .sozialwidrigkeitOffen ∧
    ausgang { k with anderesMotivWahrscheinlicher := .nein } = .sozialwidrigkeitOffen ∧
    ausgang { k with motiv := some .sprecher, brStellung := .zustimmung } = .motivOffen .sprecher := by
  decide

/-! ## Sicht ohne Grund: Ist die Kündigung unwirksam? (Paket F2, Bericht A1, Issue #852) -/

/-- **Sicht `…W` neben `ausgang` (Paket F2):** Ist die Kündigung rechtsunwirksam (§ 105 Abs 3 Z 1 und 2, Abs 5 und 7), weil die
    Anfechtungsklage Erfolg hat? `nein` heißt nicht „wirksam“: Abs 2 Satz 2 (verfrühte Kündigung) und die Klagefrist sind nicht Teil der
    Sicht. Kleene-`oder` aus
    dem Erfolg wegen eines verpönten Motivs (`motivErfolgreich`) und der Sozialwidrigkeit (`sozialwidrigW`). `ja` bei
    `unwirksamWegenMotiv` und `unwirksamWegenSozialwidrigkeit`, `nein` bei `ohneErfolgImModell`, und bei `motivOffen` `ja`, wenn die
    Sozialwidrigkeit feststeht (die Unwirksamkeit steht fest, nur der Grund ist offen), sonst `offen`; bei `sozialwidrigkeitOffen`
    `offen`. Ändert kein bestehendes Ergebnis. -/
def unwirksamW (k : Kuendigung) : Wertung := Wertung.oder (motivErfolgreich k) (sozialwidrigW k)

/-- **Satz (Sicht und Ausgang, `ja`):** `unwirksamW` ist `ja` genau dann, wenn `ausgang` die Unwirksamkeit feststellt
    (`unwirksamWegenMotiv`, `unwirksamWegenSozialwidrigkeit`) oder `motivOffen` ist, aber die Sozialwidrigkeit feststeht. -/
theorem unwirksamW_ja_gdw (k : Kuendigung) :
    unwirksamW k = .ja ↔
      ((∃ m, ausgang k = .unwirksamWegenMotiv m) ∨ ausgang k = .unwirksamWegenSozialwidrigkeit ∨
        (∃ m, ausgang k = .motivOffen m ∧ sozialwidrigW k = .ja)) := by
  unfold unwirksamW ausgang sozialAusgang
  cases hm : k.motiv <;> cases hA : k.anderesMotivWahrscheinlicher <;> cases hs : sozialwidrigW k <;>
    simp [motivErfolgreich, hm, hA, Wertung.oder, Wertung.nicht]

/-- **Satz (Sicht und Ausgang, `nein`):** `unwirksamW` ist `nein` genau dann, wenn `ausgang` `ohneErfolgImModell` ist. -/
theorem unwirksamW_nein_gdw (k : Kuendigung) :
    unwirksamW k = .nein ↔ ∃ g, ausgang k = .ohneErfolgImModell g := by
  unfold unwirksamW ausgang sozialAusgang
  cases hm : k.motiv <;> cases hA : k.anderesMotivWahrscheinlicher <;> cases hs : sozialwidrigW k <;>
    simp [motivErfolgreich, hm, hA, Wertung.oder, Wertung.nicht]

/-- **Satz (die Sicht ist nie gröber als der Ausgang):** Ist `unwirksamW` offen, ist `ausgang` offen (`sozialwidrigkeitOffen` oder
    `motivOffen`). Wo der Ausgang entschieden ist, ist also auch die Sicht entschieden. -/
theorem unwirksamW_offen_dann_ausgang_offen (k : Kuendigung) (h : unwirksamW k = .offen) : (ausgang k).IstOffen := by
  revert h
  unfold unwirksamW ausgang sozialAusgang
  cases hm : k.motiv <;> cases hA : k.anderesMotivWahrscheinlicher <;> cases hs : sozialwidrigW k <;>
    simp [motivErfolgreich, hm, hA, Wertung.oder, Wertung.nicht, Ausgang.IstOffen]

/-- **Satz (Monotonie, `unwirksamW`, Schnittstelle):** Entscheidet man die Wertungen, verfeinert sich die Sicht. -/
theorem unwirksamW_monoton : Monoton unwirksamW := by
  intro k k' h
  have hs := sozialwidrigW_mono h
  obtain ⟨_, _, hmo, hA, _⟩ := h
  show Wertung.Verfeinert (unwirksamW k) (unwirksamW k')
  unfold unwirksamW
  refine Wertung.oder_mono ?_ hs
  unfold motivErfolgreich
  rw [hmo]
  cases k.motiv with
  | none => exact Wertung.verfeinert_refl _
  | some _ => exact Wertung.nicht_mono hA

/-- Entscheidet alle fünf Wertungen in Richtung `pos`: wie `Kuendigung.entscheide`, dazu `anderesMotivWahrscheinlicher` in die
    Gegenrichtung (es steht in `motivErfolgreich` unter „nicht“). -/
def Kuendigung.entscheideAlle (pos : Bool) (k : Kuendigung) : Kuendigung :=
  { k.entscheide pos with
    anderesMotivWahrscheinlicher := entscheideWertung k.anderesMotivWahrscheinlicher (Wertung.ofBool (!pos)) }

/-- `Kuendigung.entscheideAlle` verfeinert die Kündigung. -/
theorem Kuendigung.entscheideAlle_verfeinert (pos : Bool) (k : Kuendigung) : k.Verfeinert (k.entscheideAlle pos) :=
  ⟨rfl, rfl, rfl, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
    entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩

/-- **Satz (read-once):** Das Entscheiden aller fünf Wertungen in Richtung `pos` entscheidet `unwirksamW` in Richtung `pos`: Jede der
    fünf Wertungen kommt in `unwirksamW` genau einmal vor (`anderesMotivWahrscheinlicher` in `motivErfolgreich`, die übrigen in
    `sozialwidrigW`). -/
theorem unwirksamW_entscheide (pos : Bool) (k : Kuendigung) :
    unwirksamW (k.entscheideAlle pos) = entscheideWertung (unwirksamW k) (Wertung.ofBool pos) := by
  have hs : sozialwidrigW (k.entscheideAlle pos) = entscheideWertung (sozialwidrigW k) (Wertung.ofBool pos) :=
    sozialwidrigW_entscheide pos k
  have hm : motivErfolgreich (k.entscheideAlle pos) = entscheideWertung (motivErfolgreich k) (Wertung.ofBool pos) := by
    unfold motivErfolgreich Kuendigung.entscheideAlle Kuendigung.entscheide
    cases k.motiv with
    | none => cases pos <;> rfl
    | some _ => simp only [entscheideWertung_nicht]
  unfold unwirksamW
  rw [hs, hm, entscheideWertung_oder]

/-- **Satz (Exaktheit, `unwirksamW`):** Ist die Sicht offen, gibt es zwei Verfeinerungen der fünf Wertungen, die sie zu `ja` und zu
    `nein` entscheiden (`Grundlagen.WertungSchnittstelle.Exakt.entscheide`). -/
theorem unwirksamW_exakt : Exakt unwirksamW :=
  Grundlagen.WertungSchnittstelle.Exakt.entscheide Kuendigung.entscheideAlle Kuendigung.entscheideAlle_verfeinert
    unwirksamW_entscheide

/-- **Satz (Monotonie und Exaktheit, `unwirksamW`, Schnittstelle):** Die Sicht ist offen genau dann, wenn zwei Verfeinerungen der
    Wertungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem unwirksamW_monoton_exakt : Monoton unwirksamW ∧ Exakt unwirksamW := ⟨unwirksamW_monoton, unwirksamW_exakt⟩

/-- **Beispiel (Sicht `unwirksamW`, jeder Ausgang, Issue #852):** Arbeitnehmer mit 72 Monaten im Betrieb, keine Stellungnahme des
    Betriebsrats, wesentliche Interessen beeinträchtigt, weder Person noch Betrieb rechtfertigen (die Kündigung ist sozialwidrig). Ohne
    Motiv: `ja`. Mit glaubhaft gemachtem Motiv und offenem »anderes Motiv wahrscheinlicher« ist `ausgang` `motivOffen`, die Sicht aber
    `ja` (unwirksam, nur der Grund ist offen); mit `nein` unwirksam wegen des Motivs (`ja`), mit `ja` wegen Sozialwidrigkeit (`ja`).
    Ist die Sozialwidrigkeit nicht entschieden, bleibt die Sicht bei `motivOffen` `offen`. Die Voreinstellung (alle Wertungen offen):
    `offen`. Mit `nein` bei den wesentlichen Interessen: `nein`, wie `ausgang`. Zustimmung des Betriebsrats mit überwogenem Motiv:
    `nein`. -/
theorem unwirksamW_beispiele :
    let k : Kuendigung := { monateImBetrieb := 72, brStellung := .keineStellungnahme,
                            wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .nein, betriebRechtfertigt := .nein }
    unwirksamW k = .ja ∧ ausgang k = .unwirksamWegenSozialwidrigkeit ∧
    ausgang { k with motiv := some .sprecher } = .motivOffen .sprecher ∧
    unwirksamW { k with motiv := some .sprecher } = .ja ∧
    unwirksamW { k with motiv := some .sprecher, anderesMotivWahrscheinlicher := .nein } = .ja ∧
    unwirksamW { k with motiv := some .sprecher, anderesMotivWahrscheinlicher := .ja } = .ja ∧
    ausgang { k with motiv := some .sprecher, personRechtfertigt := .offen } = .motivOffen .sprecher ∧
    unwirksamW { k with motiv := some .sprecher, personRechtfertigt := .offen } = .offen ∧
    unwirksamW { monateImBetrieb := 72, brStellung := .keineStellungnahme } = .offen ∧
    unwirksamW { monateImBetrieb := 72, brStellung := .keineStellungnahme, wesentlicheInteressenBeeintraechtigt := .nein } = .nein ∧
    unwirksamW { monateImBetrieb := 72, brStellung := .zustimmung, motiv := some .sprecher,
                 anderesMotivWahrscheinlicher := .ja } = .nein := by
  decide

end AustrianLawLean.ArbVG.Kuendigungsanfechtung
