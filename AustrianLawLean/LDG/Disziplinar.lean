import AustrianLawLean.BDG.Disziplinar
import AustrianLawLean.LDG.Ruhestand

/-!
# Landeslehrer: Disziplinarstrafen und Verjährung (§§ 70, 72, 123 Abs 99 LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 70 (`NOR40265447`, in Kraft seit 1. Jänner 2025; davor `NOR40172304`), § 72 (`NOR40265448`, in Kraft seit 1. Jänner 2025; davor `NOR40160322`), § 123 Abs 99 (`NOR40277183`).
§ 70 und § 72 lauten in den Fassungen vom 2. Jänner 2027, 2. September 2027 und 2. September 2029 gleich (mit `--datum` geprüft); eine kundgemachte künftige Fassung gibt es nicht.

Zum Rechtsrahmen (Art 14 Abs 2 B-VG: Gesetzgebung Bund, Vollziehung Länder; weit überwiegend unmittelbar anwendbar, einzelne Grundsatzbestimmungen) siehe `LDG.Ernennung`; die zur Durchführung des Disziplinarverfahrens berufene Behörde bestimmt der Landesgesetzgeber
(Art 14 Abs 4 lit a B-VG; § 72 Abs 1 spricht deshalb von der „landesgesetzlich hierzu berufenen Behörde“). Der Wortlaut der neuen Fassung von § 70 Abs 1 und § 72 Abs 1 folgt dem BDG (§ 92 Abs 1, § 94 Abs 1):
Das Modul verwendet deshalb die Rechnung von `BDG.Disziplinar` und weist die Gleichheit aus (`ab_2025_wie_bdg`, `geldleistung_neu_wie_bdg`).

Zitate:
* **§ 70 Abs 1 LDG (seit 1. 1. 2025):** „Disziplinarstrafen sind 1. der Verweis, 2. die Geldbuße bis zur Höhe eines Monatsbezugs, 3. die Geldstrafe in der Höhe von mehr als einem Monatsbezug bis zu fünf Monatsbezügen,
  4. die Entlassung.“
* **§ 70 Abs 1 LDG (bis 31. 12. 2024):** „Disziplinarstrafen sind 1. der Verweis, 2. die Geldbuße bis zur Höhe eines halben Monatsbezuges, 3. die Geldstrafe in der Höhe von einem Monatsbezug bis zu fünf Monatsbezügen, 4. die Entlassung.“
* **§ 70 Abs 2 Satz 1 und 2 LDG (seit 1. 1. 2025):** „In den Fällen des Abs. 1 Z 2 und 3 ist von dem Monatsbezug auszugehen, der dem Landeslehrer auf Grund seiner besoldungsrechtlichen Stellung im Zeitpunkt der Fällung des
  Disziplinarerkenntnisses bzw. im Zeitpunkt der Verhängung der Disziplinarverfügung gebührt. Gebührt der Landeslehrperson zum maßgebenden Zeitpunkt kein Monatsbezug, so ist vom letzten der Landeslehrperson
  gebührenden Monatsbezug auszugehen.“
* **§ 70 Abs 2 Satz 3 LDG:** „Allfällige Kürzungen des Monatsbezuges sind bei der Strafbemessung nicht zu berücksichtigen.“
* **§ 72 Abs 1 LDG (seit 1. 1. 2025):** „Die Landeslehrperson darf wegen einer Dienstpflichtverletzung nicht mehr bestraft werden, wenn gegen sie nicht 1. innerhalb von sechs Monaten, gerechnet von dem Zeitpunkt, zu dem
  der zur Durchführung des Disziplinarverfahrens berufenen Behörde die Dienstpflichtverletzung zur Kenntnis gelangt ist, eine Disziplinarverfügung erlassen oder eine Anzeige an die landesgesetzlich hierzu berufene
  Behörde erstattet wurde; 2. innerhalb von einem Jahr, gerechnet von dem Zeitpunkt, zu dem der zur Durchführung des Disziplinarverfahrens berufenen Behörde die Dienstpflichtverletzung zur Kenntnis gelangt ist,
  vor der von der landesgesetzlich hierzu berufenen Behörde ein Disziplinarverfahren eingeleitet wurde; 3. innerhalb von drei Jahren, gerechnet von dem Zeitpunkt der Beendigung der Dienstpflichtverletzung, eine
  Disziplinarverfügung erlassen oder ein Disziplinarverfahren vor der landesgesetzlich hierzu berufenen Behörde eingeleitet wurde.“
* **§ 72 Abs 1a und 4 LDG:** „Drei Jahre nach der an den beschuldigten Landeslehrer erfolgten Zustellung der Entscheidung, gegen ihn ein Disziplinarverfahren durchzuführen, darf eine Disziplinarstrafe nicht mehr
  verhängt werden.“ „Hat der Sachverhalt, der einer Dienstpflichtverletzung zugrunde liegt, zu einer strafgerichtlichen Verurteilung geführt und ist die strafrechtliche Verjährungsfrist länger als die im Abs. 1 Z 3
  genannte Frist, so tritt an die Stelle dieser Frist die strafrechtliche Verjährungsfrist.“
* **§ 72 Abs 2 Einleitung LDG:** „Der Lauf der in Abs. 1 und 1a genannten Fristen wird - sofern der der Dienstpflichtverletzung zugrundeliegende Sachverhalt Gegenstand der Anzeige oder eines der folgenden Verfahren ist -
  gehemmt 1. für die Dauer eines Verfahrens vor dem Verfassungs- oder Verwaltungsgerichtshof, 2. für die Dauer eines Strafverfahrens nach der StPO“.
* **§ 123 Abs 99 LDG:** „Auf Dienstpflichtverletzungen, die bis zum Ablauf des 31. Dezember 2024 begangen werden, ist weiterhin § 70 Abs. 2 in der bis dahin geltenden Fassung anzuwenden. Auf Dienstpflichtverletzungen, die
  der zur Durchführung des Disziplinarverfahrens berufenen Behörde bis zum Ablauf des 31. Dezember 2024 zur Kenntnis gelangen, ist weiterhin § 72 in der bis dahin geltenden Fassung anzuwenden. Auf Disziplinarverfahren,
  die von der landesgesetzlich zur Durchführung des Disziplinarverfahrens berufenen Behörde bis zum Ablauf des 31. Dezember 2024 eingeleitet werden, ist weiterhin § 86 Abs. 2 in der bis dahin geltenden Fassung anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. (Das Zitat der Fassung bis 31. 12. 2024 stammt aus `ris.py … --datum 2024-12-31`; `zitate.py` prüft die frühere NOR nicht, weil sie hier nur im Fließtext steht.)

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §72" --gericht Vwgh --text` (27 Treffer, die ersten zehn gelesen) und `"LDG 1984 §70"` (63 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2025/09/0091 (ECLI:AT:VWGH:2026:RA2025090091.L05):** »Der Gesetzgeber stellt beim Beginn des Fristenlaufs der Verjährungsfrist nach § 72 Abs. 1 Z 1 LDG 1984 auf die Kenntnis der Dienstpflichtverletzung durch die "zur
  Durchführung des Disziplinarverfahrens berufene Behörde" ab.« Welche Behörde das ist, bestimmt der Landesgesetzgeber; das Modell nimmt den Tag der Kenntnis als Angabe (`BDG.Disziplinar.Verfolgung.kenntnis`).
* **VwGH Ra 2024/09/0028 (ECLI:AT:VWGH:2024:RA2024090028.L03):** »Das Verfolgungs- und Bestrafungshindernis der Verjährung ist von Amts wegen wahrzunehmen«. Das Modell prüft deshalb die Verjährung bei jeder Strafentscheidung.
* **VwGH Ra 2024/09/0028 (ECLI:AT:VWGH:2024:RA2024090028.L02):** »Wie der VwGH bereits zur insoweit vergleichbaren Bestimmung des § 94 Abs. 1 Z 1 BDG 1979 festgehalten hat, reicht in Ansehung des auf eine bestimmte Bezugsperson
  abgestimmten Tatbestandsmerkmals "gegen ihn" die Zustellung des Einleitungsbeschlusses innerhalb der sechsmonatigen Frist an den Disziplinaranwalt oder an die Dienstbehörde nicht aus, um den Eintritt der
  Verfolgungsverjährung gegenüber den einer Dienstpflichtverletzung beschuldigten Beamten zu verhindern«. Die Rechtssätze beziehen sich auf die Fassung bis 31. 12. 2024 (Abs 1 Z 1 alt: Disziplinarverfügung erlassen **oder Disziplinarverfahren eingeleitet** innerhalb von sechs Monaten). In der neuen Fassung steht
  die Einleitung in Z 2 (ein Jahr), Z 1 nennt Disziplinarverfügung und Anzeige; das Merkmal „gegen sie“ steht im Einleitungssatz aller drei Ziffern. Dass der Rechtssatz für die Einleitung nach Z 2 neu gilt, ist eine
  Übertragung auf die geänderte Fassung (Lesart); das Modell übernimmt die Rechnung des BDG, in dem § 94 Abs 1 gleich gebaut ist.
* **Issue #267, teilweise (Analogie, Parallelnormen; Stand 10. 12. 2026):** **VwGH 2009/09/0132, 29. 4. 2011** (Entscheidungstext JWT_2009090132_20110429X00; Rechtssatz JWR_2009090132_20110429X01, BDG 1979): »Daher kann es auch keinem Zweifel unterliegen, dass die Anwendung von ungünstigeren Strafzumessungsregeln in einem Fall unzulässig ist, wenn diese zum Zeitpunkt der Tat noch nicht gegolten haben«; im Entscheidungstext (`ECLI:AT:VWGH:2011:2009090132.X00`): »Auch ist auf die zum Zeitpunkt der Tatbegehung geltende Rechtslage abzustellen«. **VwGH 99/09/0028, 21. 6. 2000** (JWR_1999090028_20000621X04, Wiener Dienstordnung: der Rechtssatz nennt die DO 1966 und 1974, der Entscheidungstext die DO 1966 gegenüber der DO 1994): »Ändert sich zwischen der Tat und der Verfolgung die Rechtslage, so gilt im Falle der Strafbarkeit nach beiden Rechtslagen das Günstigkeitsprinzip, das heißt, dass jene Normen zur Anwendung gelangen, die in ihrer Gesamtschau für den Beschuldigten günstiger sind.«
  Beide betreffen nicht das LDG und nicht die Geldbuße; die Übertragung auf § 70 Abs 1 LDG ist Analogie. Abgefragt (VwGH, Volltext): „Günstigkeitsprinzip“ (36 Treffer, kein LDG), Norm BDG 1979 §92 mit „Günstigkeitsprinzip“ (0), „Tatzeit“ (2), Norm LDG 1984 §70 mit „Rechtslage“ (6); nichts zu § 70 Abs 1 LDG selbst. BDG § 92 Abs 1 in der Fassung 2019 (Geldbuße bis ein Monatsbezug): § 284 Abs 103 BDG regelt nur das Inkrafttreten.
* **VwGH Ra 2020/09/0051 (ECLI:AT:VWGH:2020:RA2020090051.L03):** »Während nach § 32 Abs. 1 StGB Grundlage für die Bemessung der Strafe die Schuld des Täters ist, ist nach § 71 Abs. 1 LDG 1984 das Maß für die Höhe der
  (Disziplinar-)Strafe die Schwere der Dienstpflichtverletzung.« Die Strafbemessung ist Wertung und nicht modelliert; das Modul prüft nur den Rahmen (`LDG.Disziplinar.geldleistung`).
* **VwGH Ra 2022/09/0043 (ECLI:AT:VWGH:2022:RA2022090043.L06):** »Auf eine allfällig bereits mögliche Ruhestandsversetzung des Beamten ist im Disziplinarverfahren nicht Rücksicht zu nehmen«. Ruhestand siehe `LDG.Ruhestand`.

## Befunde

* **Strafrahmen (`strafrahmen_grenzen`, `luecke_nur_in_alter_fassung`):** Seit 1. 1. 2025: Geldbuße bis einschließlich eines Monatsbezugs, Geldstrafe über einem bis einschließlich fünf Monatsbezügen. Bis 31. 12. 2024: Geldbuße bis zu
  einem halben Monatsbezug, Geldstrafe **von** einem bis fünf Monatsbezügen. Damit hatte die alte Fassung eine Lücke: Beträge über einem halben und unter einem Monatsbezug waren keine zulässige Geldleistung. Die neue kennt sie nicht.
* **Monatsbezug (`monatsbezug_fassungen`):** Seit der neuen Fassung (für Dienstpflichtverletzungen ab 1. 1. 2025) gilt bei fehlendem Monatsbezug der letzte gebührende; für Dienstpflichtverletzungen bis 31. 12. 2024 bleibt es bei
  der alten Fassung des Abs 2 (keine solche Regel).
* **Verjährung (`verjaehrung_gate`, `verjaehrung_beispiele`):** Auf Dienstpflichtverletzungen, die der Behörde ab 1. 1. 2025 zur Kenntnis gelangen, gilt die Rechnung des BDG (sechs Monate für Verfügung oder Anzeige, ein Jahr für die
  Einleitung, drei Jahre ab Ende der Dienstpflichtverletzung oder die längere strafrechtliche Frist, drei Jahre nach Zustellung der Einleitungsentscheidung für die Strafe, gehemmt für die Dauer der Verfahren nach Abs 2 und 3);
  bei Kenntnis bis 31. 12. 2024 bleibt die alte Fassung des § 72 anzuwenden.

**Annahmen und Lesarten:**
* **Welcher Strafrahmen für Taten vor 2025?** § 123 Abs 99 ordnet die alte Fassung nur für § 70 **Abs 2**, § 72 und § 86 Abs 2 an. Für § 70 **Abs 1** gibt es keine Übergangsregel. Das Modell nimmt deshalb den **Zeitpunkt der
  Strafentscheidung** (ab 1. 1. 2025 neue Fassung, davor alte). Ob für Taten vor 2025 die mildere Fassung gilt (etwa Art 7 EMRK), sagt der Text nicht; die neue Obergrenze der Geldbuße (ein ganzer statt ein halber Monatsbezug) ist
  strenger. **Lesart, Issue #267, teilweise:** Die Materialien (Bericht des Budgetausschusses 2711 d.B. XXVII. GP, Zu Art. 5 Z 13, 14 und 24) sagen zum Übergang nichts; sie nennen als Zweck den Gleichklang mit § 92 BDG 1979 (BGBl. I Nr. 58/2019). Auch § 284 Abs 103 BDG setzt § 92 Abs 1 Z 2 und 3 in der Fassung BGBl. I Nr. 58/2019 nur in Kraft, ohne Übergangsregel.
  Der VwGH stellt im Disziplinarrecht dagegen auf die **Tatzeit** ab und wendet bei Rechtsänderung die in der Gesamtschau günstigere Rechtslage an (siehe `## Rechtsprechung`, Analogie zum BDG und zur Wiener Dienstordnung). Das Modell (`geldleistung`, Tag der Entscheidung) folgt dem nicht; es ist deshalb für Taten bis 31. 12. 2024 mit Entscheidung ab 1. 1. 2025 nur eine Lesart. Ob die neue Geldbuße bis zu einem ganzen Monatsbezug gegenüber der Lücke der alten Fassung „günstiger“ ist, ist eine Wertung, die nicht modelliert ist.
  Beispiel (`beispiel_issue_267`): Tat 10. 12. 2024, Entscheidung 15. 3. 2025, 0,8 Monatsbezüge: alte Fassung Lücke, neue Geldbuße; das Modell liefert Geldbuße.
* Die Fassung für den Monatsbezug nach Abs 2 richtet sich nach dem Tag der Dienstpflichtverletzung (Abs 99 Satz 1: „begangen“), die für die Verjährung nach dem Tag der Kenntnis (Satz 2: „zur Kenntnis gelangen“). Das Modell folgt dem Wortlaut.
  Bei Dauer- oder Fortsetzungsdelikten („bis zum Ablauf des 31. Dezember 2024 begangen“) kann das zweifelhaft sein; nicht modelliert. **Lesart.**
* Die Hemmung (Abs 2, 2a, 3) ist als Anzahl gehemmter Tage Angabe des Aufrufers (nicht überlappend), wie im BDG.
* Die Rechnung der Fristen (Tag gleicher Benennung, `Grundlagen.Datum.plusMonate`, `plusJahre`) ist die des BDG-Moduls; `pruefeVerjaehrung` rechnet das Fristende rechnerisch und gibt `offenFristende`, wenn die Handlung zwischen diesem Tag und dem nächsten Werktag liegt. `pruefeVerjaehrungMitKalender` verschiebt jedes Fristende, das auf einen Samstag, Sonntag oder Feiertag fällt, auf den nächsten Werktag (Kalender als Parameter).
  **Issue #271, teilweise (Stand 10. 12. 2026):** Die Verjährung verlangt eine Handlung der Behörde innerhalb der Frist (Disziplinarverfügung erlassen, Anzeige erstattet, Disziplinarverfahren eingeleitet; Abs 1a: Strafe verhängt). Fällt das Fristende auf einen Samstag, Sonntag oder Feiertag, schließt die Frist den nächsten Werktag ein,
  nach § 33 Abs 2 AVG (verfahrensrechtliche Frist) oder, wenn sie materiell-rechtlich ist, nach Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen, BGBl. Nr. 254/1983, das auch für Fristen des Verwaltungsrechts gilt (Wortlaut und Entscheidungen in `LDG.Ruhestand`, § 14 Abs 3).
  Am nächsten kommt VwGH 7. 4. 1995, 95/02/0014 (JWR_1995020014_19950407X01, JWT_1995020014_19950407X00): Eine Kostenvorschreibung ist „nach Ablauf von drei Jahren nach Entfernung des Gegenstandes unzulässig“ (§ 89a Abs 7 StVO); die Frist ist „materiell-rechtlicher Natur“, Art 5 des Übereinkommens gilt, und die am Montag nach dem Samstag des Fristendes erfolgte Zustellung des Bescheides war „noch rechtzeitig“.
  Das ist Analogie (andere Materie, Behördenhandlung innerhalb einer Verjährungsfrist). Zur Verjährung im Disziplinarrecht (§ 94 BDG, § 72 LDG, § 92 BDG alt) fand sich keine Entscheidung zur Verschiebung des Fristendes; ob die Frist des § 72 verfahrensrechtlich oder materiell-rechtlich ist, macht für das Ergebnis nur am 24. Dezember einen Unterschied (nur dort unterscheiden sich die Kalender).
  Abgefragt (Issue #271, Stand 10. 12. 2026): VwGH Norm „BDG 1979 §94“ (160 Treffer) und „§92“ mit den Suchworten Samstag, Sonntag, Feiertag, Werktag, Fristende, Fristberechnung (0 Treffer), Norm „LDG 1984 §72“ mit Samstag und Sonntag (0), Volltext „Verjährung“ mit Norm „AVG §33 Abs2“ (zwei Treffer, beide VStG), Norm „VStG §31“ und „§32“ mit Samstag, Sonntag, Feiertag (0); Websuche (nur Wegweiser) ohne Treffer zum Disziplinarrecht. **Offen**, welche Regel gilt; das Modell gibt daher in `pruefeVerjaehrung` für die Tage dazwischen `offenFristende` und rechnet in `pruefeVerjaehrungMitKalender` mit Verschiebung.

## Nicht modelliert

* Die alte Fassung des § 72 (bis 31. 12. 2024, mit Verlängerung der Sechs-Monats-Frist um sechs Monate bei Ermittlungen im Auftrag der Disziplinarkommission): Das Modell meldet `alteFassungNichtModelliert`.
* Die Strafbemessung (§ 71), die Disziplinarverfügung (§ 100), das Verfahren vor der Disziplinarkommission (§§ 91 ff), die Suspendierung (§ 112), die Auszahlung gekürzter Bezüge und die Folgen für das Dienstverhältnis
  (§ 16 Abs 1 Z 3a, Z 4: `LDG.Ernennung`, `Auflösung`); die Disziplinarstrafen für Landeslehrer des Ruhestandes (§ 74).
* Das Landesrecht, das Behörden und Verfahren regelt (Art 14 Abs 4 lit a B-VG, Landeslehrer-Diensthoheitsgesetze).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 70, 72, 123 Abs 99 LDG (Strafrahmen, Monatsbezug, Verjährung, Übergang 2025), VwGH Ra 2024/09/0028, Ra 2025/09/0091 | `geldleistung_neu_wie_bdg`, `strafrahmen_grenzen`, `luecke_nur_in_alter_fassung`, `monatsbezug_fassungen`, `ab_2025_wie_bdg`, `verjaehrung_gate`, `verjaehrung_beispiele`

namespace AustrianLawLean.LDG.Disziplinar

open Grundlagen
open Grundlagen.Datum

/-! ## Strafrahmen (§ 70 Abs 1 LDG) -/

/-- Welche Geldleistung zu einem Betrag (in Cent) gehört, bei Monatsbezug `monatsbezug` (in Cent). -/
inductive Geldleistung where
  /-- Geldbuße. -/
  | geldbusse
  /-- Geldstrafe. -/
  | geldstrafe
  /-- Nur in der Fassung bis 31. 12. 2024: Der Betrag liegt über einem halben und unter einem Monatsbezug und ist keine zulässige Geldleistung. -/
  | luecke
  /-- Über fünf Monatsbezüge: keine zulässige Disziplinarstrafe. -/
  | ueberHoechstmass
  deriving DecidableEq, Repr

/-- § 70 Abs 1 Z 2 und 3 LDG in der Fassung bis 31. 12. 2024: Geldbuße bis zu einem halben Monatsbezug, Geldstrafe von einem bis fünf Monatsbezügen. -/
def geldleistungAlt (betrag monatsbezug : Nat) : Geldleistung :=
  if 2 * betrag ≤ monatsbezug then .geldbusse
  else if betrag < monatsbezug then .luecke
  else if betrag ≤ 5 * monatsbezug then .geldstrafe
  else .ueberHoechstmass

/-- § 70 Abs 1 Z 2 und 3 LDG in der Fassung seit 1. 1. 2025: wie § 92 Abs 1 BDG (`BDG.Disziplinar.geldstrafenart`). -/
def geldleistungNeu (betrag monatsbezug : Nat) : Geldleistung :=
  match BDG.Disziplinar.geldstrafenart betrag monatsbezug with
  | .geldbusse => .geldbusse
  | .geldstrafe => .geldstrafe
  | .ueberHoechstmass => .ueberHoechstmass

/-- Die Geldleistung nach der Fassung zum Zeitpunkt der Strafentscheidung (Lesart: Abs 99 sagt zu Abs 1 nichts; ab 1. 1. 2025 die neue Fassung, davor die alte). -/
def geldleistung (entscheidung : Datum) (betrag monatsbezug : Nat) : Geldleistung :=
  if le ⟨2025, 1, 1⟩ entscheidung then geldleistungNeu betrag monatsbezug else geldleistungAlt betrag monatsbezug

/-- Befund: Die neue Fassung ist die des BDG (ausgewiesen: Definition). -/
theorem geldleistung_neu_wie_bdg (b m : Nat) :
    (geldleistungNeu b m = .geldbusse ↔ BDG.Disziplinar.geldstrafenart b m = .geldbusse) ∧
    (geldleistungNeu b m = .geldstrafe ↔ BDG.Disziplinar.geldstrafenart b m = .geldstrafe) := by
  unfold geldleistungNeu
  cases BDG.Disziplinar.geldstrafenart b m <;> simp

/-- Grenzen auf beiden Seiten, bei einem Monatsbezug von 3 000,00 € (300 000 Cent): Neue Fassung: 300 000 Cent (genau ein Monatsbezug) Geldbuße, 300 001 Geldstrafe, 1 500 000 (fünf Monatsbezüge) Geldstrafe,
    1 500 001 darüber. Alte Fassung: 150 000 (ein halber) Geldbuße, 150 001 Lücke, 299 999 Lücke, 300 000 Geldstrafe, 1 500 000 Geldstrafe, 1 500 001 darüber. Entscheidung am 31. 12. 2024 alt, am 1. 1. 2025 neu. -/
theorem strafrahmen_grenzen :
    geldleistungNeu 300000 300000 = .geldbusse ∧ geldleistungNeu 300001 300000 = .geldstrafe ∧
    geldleistungNeu 1500000 300000 = .geldstrafe ∧ geldleistungNeu 1500001 300000 = .ueberHoechstmass ∧
    geldleistungAlt 150000 300000 = .geldbusse ∧ geldleistungAlt 150001 300000 = .luecke ∧
    geldleistungAlt 299999 300000 = .luecke ∧ geldleistungAlt 300000 300000 = .geldstrafe ∧
    geldleistungAlt 1500000 300000 = .geldstrafe ∧ geldleistungAlt 1500001 300000 = .ueberHoechstmass ∧
    geldleistung ⟨2024, 12, 31⟩ 200000 300000 = .luecke ∧ geldleistung ⟨2025, 1, 1⟩ 200000 300000 = .geldbusse := by
  decide

/-- Issue #267, Beispiel: Tat am 10. 12. 2024, Entscheidung am 15. 3. 2025, Strafe 0,8 Monatsbezüge (240 000 von 300 000 Cent). Alte Fassung: Lücke (weder Geldbuße noch Geldstrafe); neue Fassung: Geldbuße. Das Modell (Tag der Entscheidung) liefert die Geldbuße; bei Entscheidung am 31. 12. 2024 wäre es die Lücke. Gegenprobe: 0,5 Monatsbezüge sind in beiden Fassungen Geldbuße. -/
theorem beispiel_issue_267 :
    geldleistungAlt 240000 300000 = .luecke ∧ geldleistungNeu 240000 300000 = .geldbusse ∧
    geldleistung ⟨2025, 3, 15⟩ 240000 300000 = .geldbusse ∧ geldleistung ⟨2024, 12, 31⟩ 240000 300000 = .luecke ∧
    geldleistungAlt 150000 300000 = .geldbusse ∧ geldleistungNeu 150000 300000 = .geldbusse := by
  decide

/-- Befund: Die Lücke gibt es nur in der alten Fassung: Bei einer Entscheidung ab 1. 1. 2025 ist nie ein Betrag in der Lücke; in der alten Fassung bei jedem Monatsbezug ab 3 Cent ein Betrag (ein halber plus 1 Cent). -/
theorem luecke_nur_in_alter_fassung :
    (∀ (e : Datum) (b m : Nat), le ⟨2025, 1, 1⟩ e = true → geldleistung e b m ≠ .luecke) ∧
    (∀ m : Nat, 3 ≤ m → ∃ b, geldleistungAlt b m = .luecke) := by
  constructor
  · intro e b m he
    simp only [geldleistung, he, ite_true]
    unfold geldleistungNeu
    cases BDG.Disziplinar.geldstrafenart b m <;> simp
  · intro m hm
    refine ⟨m / 2 + 1, ?_⟩
    unfold geldleistungAlt
    have h1 : ¬ 2 * (m / 2 + 1) ≤ m := by omega
    have h2 : m / 2 + 1 < m := by omega
    simp [h1, h2]

/-! ## Maßgeblicher Monatsbezug (§ 70 Abs 2 LDG) -/

/-- § 70 Abs 2: Der maßgebliche Monatsbezug in Cent. `begangen` ist der Tag der Dienstpflichtverletzung (§ 123 Abs 99 Satz 1), `aktuell` der zum Zeitpunkt der Fällung des Disziplinarerkenntnisses beziehungsweise der Verhängung der
    Disziplinarverfügung gebührende Monatsbezug (`none`: es gebührt keiner), `letzter` der letzte gebührende. Für Dienstpflichtverletzungen bis 31. 12. 2024 bleibt es bei der alten Fassung des Abs 2: ohne gebührenden Monatsbezug
    gibt es keinen (`none`). Seit der neuen Fassung gilt dann der letzte gebührende. -/
def massgeblicherMonatsbezug (begangen : Datum) (aktuell : Option Nat) (letzter : Nat) : Option Nat :=
  if le begangen ⟨2024, 12, 31⟩ then aktuell else BDG.Disziplinar.massgeblicherMonatsbezug begangen aktuell letzter

/-- Befund: Bei einer Dienstpflichtverletzung am 31. 12. 2024 und fehlendem Monatsbezug gibt es keinen maßgeblichen (alte Fassung), bei einer am 1. 1. 2025 den letzten gebührenden (neu); gebührt ein Monatsbezug, ist es der aktuelle. -/
theorem monatsbezug_fassungen :
    massgeblicherMonatsbezug ⟨2024, 12, 31⟩ none 300000 = none ∧ massgeblicherMonatsbezug ⟨2025, 1, 1⟩ none 300000 = some 300000 ∧
    massgeblicherMonatsbezug ⟨2024, 12, 31⟩ (some 310000) 300000 = some 310000 ∧ massgeblicherMonatsbezug ⟨2025, 1, 1⟩ (some 310000) 300000 = some 310000 := by
  decide

/-! ## Verjährung (§ 72 LDG) -/

/-- Ergebnis der Verjährungsprüfung nach der Fassung. -/
inductive Verjaehrung where
  /-- Die Dienstpflichtverletzung ist der Behörde bis 31. 12. 2024 zur Kenntnis gelangt: Die alte Fassung des § 72 bleibt anzuwenden (§ 123 Abs 99); sie ist nicht modelliert. -/
  | alteFassungNichtModelliert
  /-- Die Dienstpflichtverletzung ist der Behörde ab 1. 1. 2025 zur Kenntnis gelangt: das Ergebnis nach der Rechnung des BDG. -/
  | neu (p : BDG.Disziplinar.Verjaehrungspruefung)
  deriving DecidableEq, Repr

/-- § 72 Abs 1 bis 4 und § 123 Abs 99 Satz 2: Prüfung, ob die Verfolgung wegen der Strafentscheidung am Tag `strafentscheidung` noch zulässig ist. -/
def pruefeVerjaehrung (v : BDG.Disziplinar.Verfolgung) (strafentscheidung : Datum) : Verjaehrung :=
  if le v.kenntnis ⟨2024, 12, 31⟩ then .alteFassungNichtModelliert
  else .neu (BDG.Disziplinar.pruefeVerjaehrung v strafentscheidung)

/-- Befund: Bei Kenntnis ab 1. 1. 2025 ist das Ergebnis genau das des BDG (ausgewiesen: Definition). -/
theorem ab_2025_wie_bdg (v : BDG.Disziplinar.Verfolgung) (s : Datum) (h : le v.kenntnis ⟨2024, 12, 31⟩ = false) :
    pruefeVerjaehrung v s = .neu (BDG.Disziplinar.pruefeVerjaehrung v s) := by
  simp [pruefeVerjaehrung, h]

/-- Befund: Bei Kenntnis bis 31. 12. 2024 gibt das Modell nie ein Ergebnis nach der neuen Fassung. -/
theorem verjaehrung_gate (v : BDG.Disziplinar.Verfolgung) (s : Datum) (h : le v.kenntnis ⟨2024, 12, 31⟩ = true) :
    pruefeVerjaehrung v s = .alteFassungNichtModelliert := by
  simp [pruefeVerjaehrung, h]

set_option maxRecDepth 100000 in
/-- Beispiele (alle Ausgänge). Felder von `BDG.Disziplinar.Verfolgung`: Kenntnis, Ende, Weg, Verfügung oder Anzeige, Einleitung, Zustellung der Einleitung, Hemmungstage (Abs 2 und 3), Hemmungstage (Abs 2a), strafrechtliche Verjährung.
    Kenntnis 1. 3. 2025: sechs Monate enden am 1. 9. 2025 (Verfügung am 1. 9. verjährungsunterbrechend, am 2. 9. nicht, mit einem gehemmten Tag doch); Einleitung bis Sonntag, 1. 3. 2026 (Z 2), am Montag, 2. 3. 2026 offen, am 3. 3. 2026 nicht mehr;
    Strafe bis drei Jahre nach Zustellung der Einleitung (10. 3. 2026): bis Samstag, 10. 3. 2029, am Montag, 12. 3. 2029 offen, am 13. 3. 2029 nicht mehr; Kenntnis am 31. 12. 2024: alte Fassung, am 1. 1. 2025 neue. -/
theorem verjaehrung_beispiele :
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfuegung, some ⟨2025, 9, 1⟩, none, none, 0, 0, none⟩ ⟨2025, 10, 1⟩ = .neu .verfolgbar ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfuegung, some ⟨2025, 9, 2⟩, none, none, 0, 0, none⟩ ⟨2025, 10, 1⟩ = .neu .verjaehrtZ1SechsMonate ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfuegung, some ⟨2025, 9, 2⟩, none, none, 1, 0, none⟩ ⟨2025, 10, 1⟩ = .neu .verfolgbar ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfahren, some ⟨2025, 8, 1⟩, some ⟨2026, 3, 1⟩, some ⟨2026, 3, 10⟩, 0, 0, none⟩ ⟨2029, 3, 10⟩ = .neu .verfolgbar ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfahren, some ⟨2025, 8, 1⟩, some ⟨2026, 3, 2⟩, some ⟨2026, 3, 10⟩, 0, 0, none⟩ ⟨2029, 3, 10⟩ = .neu .offenFristende ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfahren, some ⟨2025, 8, 1⟩, some ⟨2026, 3, 3⟩, some ⟨2026, 3, 10⟩, 0, 0, none⟩ ⟨2029, 3, 10⟩ = .neu .verjaehrtZ2EinJahr ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfahren, some ⟨2025, 8, 1⟩, some ⟨2026, 3, 1⟩, some ⟨2026, 3, 10⟩, 0, 0, none⟩ ⟨2029, 3, 12⟩ = .neu .offenFristende ∧
    pruefeVerjaehrung ⟨⟨2025, 3, 1⟩, ⟨2025, 2, 1⟩, .disziplinarverfahren, some ⟨2025, 8, 1⟩, some ⟨2026, 3, 1⟩, some ⟨2026, 3, 10⟩, 0, 0, none⟩ ⟨2029, 3, 13⟩ = .neu .verjaehrtAbs1a ∧
    pruefeVerjaehrung ⟨⟨2024, 12, 31⟩, ⟨2024, 12, 1⟩, .disziplinarverfuegung, some ⟨2025, 1, 15⟩, none, none, 0, 0, none⟩ ⟨2025, 2, 1⟩ = .alteFassungNichtModelliert ∧
    pruefeVerjaehrung ⟨⟨2025, 1, 1⟩, ⟨2024, 12, 1⟩, .disziplinarverfuegung, some ⟨2025, 1, 15⟩, none, none, 0, 0, none⟩ ⟨2025, 2, 1⟩ = .neu .verfolgbar := by
  decide

/-- Das Fristende `d` (nach Hemmung) auf den nächsten Werktag des Kalenders `k` verschoben (Issue #271). -/
def verschoben (k : AVG.Fristen.Kalender) (d : Datum) : Datum := LDG.Ruhestand.fristendeNachKalender k d

/-- Ob eine Handlung bis zum Fristende gesetzt ist (`none`: nicht gesetzt). -/
def gesetztBis (tag : Option Datum) (ende : Datum) : Bool :=
  match tag with
  | some d => d.le ende
  | none => false

/-- § 72 mit Verschiebung jedes Fristendes (Samstag, Sonntag, Feiertag) auf den nächsten Werktag: sonst wie `pruefeVerjaehrung` (Rechnung des BDG, Hemmung in gehemmten Tagen; das gehemmte Ende wird verschoben).
    Lesart (Issue #271, siehe Kopf). -/
def pruefeVerjaehrungMitKalender (k : AVG.Fristen.Kalender) (v : BDG.Disziplinar.Verfolgung) (strafentscheidung : Datum) : Verjaehrung :=
  if le v.kenntnis ⟨2024, 12, 31⟩ then .alteFassungNichtModelliert
  else
    let ende : Datum → Datum := fun d => verschoben k (d.plusTage (v.hemmungTage + v.hemmungAbs2aTage))
    .neu <|
      if !gesetztBis v.verfuegungOderAnzeige (ende (v.kenntnis.plusMonate 6)) then .verjaehrtZ1SechsMonate
      else match v.weg with
        | .disziplinarverfuegung =>
            if !gesetztBis v.verfuegungOderAnzeige (ende (v.ende.plusJahre (BDG.Disziplinar.fristJahreZ3 v))) then .verjaehrtZ3DreiJahre
            else .verfolgbar
        | .disziplinarverfahren =>
            if !gesetztBis v.einleitung (ende (v.kenntnis.plusJahre 1)) then .verjaehrtZ2EinJahr
            else if !gesetztBis v.einleitung (ende (v.ende.plusJahre (BDG.Disziplinar.fristJahreZ3 v))) then .verjaehrtZ3DreiJahre
            else match v.zustellungEinleitung with
              | some z => if strafentscheidung.le (verschoben k ((z.plusJahre 3).plusTage v.hemmungTage)) then .verfolgbar else .verjaehrtAbs1a
              | none => .verfolgbar

set_option maxRecDepth 100000 in
/-- Beispiel aus Issue #271 (Kalender 2026 und 2027): Kenntnis am 4. 3. 2027, die sechs Monate enden rechnerisch am Samstag, 4. 9. 2027. Disziplinarverfügung am Montag, 6. 9. 2027: mit Verschiebung verfolgbar, nach der Rechnung des BDG
    offen; am Dienstag, 7. 9. 2027: in beiden verjährt; am Samstag, 4. 9. 2027 selbst: in beiden verfolgbar. -/
theorem verjaehrung_verschiebung :
    let v := fun (tag : Datum) => (⟨⟨2027, 3, 4⟩, ⟨2027, 2, 1⟩, .disziplinarverfuegung, some tag, none, none, 0, 0, none⟩ : BDG.Disziplinar.Verfolgung)
    pruefeVerjaehrungMitKalender AVG.Fristen.kalender2026 (v ⟨2027, 9, 6⟩) ⟨2027, 10, 1⟩ = .neu .verfolgbar ∧
    pruefeVerjaehrung (v ⟨2027, 9, 6⟩) ⟨2027, 10, 1⟩ = .neu .offenFristende ∧
    pruefeVerjaehrungMitKalender AVG.Fristen.kalender2026 (v ⟨2027, 9, 7⟩) ⟨2027, 10, 1⟩ = .neu .verjaehrtZ1SechsMonate ∧
    pruefeVerjaehrung (v ⟨2027, 9, 7⟩) ⟨2027, 10, 1⟩ = .neu .verjaehrtZ1SechsMonate ∧
    pruefeVerjaehrungMitKalender AVG.Fristen.kalender2026 (v ⟨2027, 9, 4⟩) ⟨2027, 10, 1⟩ = .neu .verfolgbar ∧
    pruefeVerjaehrung (v ⟨2027, 9, 4⟩) ⟨2027, 10, 1⟩ = .neu .verfolgbar := by
  decide

end AustrianLawLean.LDG.Disziplinar
