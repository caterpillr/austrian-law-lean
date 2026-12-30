import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Firmenbuch: Führung, Eintragung, Einsicht, Veröffentlichung, Anmeldung (§§ 7 bis 12 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 7 (`NOR40069779`), § 8 (`NOR40069780`), § 9 (`NOR40069781`), § 10 (`NOR40248500`), § 11 (`NOR40248501`), § 12 (`NOR40069784`).

Zitate:
* **§ 7 UGB:**
  * § 7: „Das Firmenbuch wird von den Gerichten geführt.“
* **§ 8 UGB:**
  * § 8 Abs 1 Satz 1: „Unternehmerisch tätige natürliche Personen, die nach § 189 der Pflicht zur Rechnungslegung unterliegen, sind verpflichtet, sich in das Firmenbuch eintragen zu lassen.“
  * § 8 Abs 1 Satz 2: „Andere Einzelunternehmer sind dazu berechtigt.“
  * § 8 Abs 1 Satz 3: „Eine freiwillige Eintragung ist auf Antrag wieder zu löschen.“
  * § 8 Abs 2: „Die Eintragung von Unternehmern kraft Rechtsform, offenen Gesellschaften, Kommanditgesellschaften und anderen Rechtsträgern wird in den für sie geltenden Sonderbestimmungen geregelt.“
  * § 8 Abs 3: „Betreiben mehrere Personen ein Unternehmen in der Rechtsform einer Gesellschaft bürgerlichen Rechts (§§ 1175 ff. ABGB) und überschreitet die Gesellschaft den Schwellenwert des § 189, so sind sie zur Eintragung der Gesellschaft als offene Gesellschaft oder als Kommanditgesellschaft verpflichtet.“
* **§ 9 UGB:**
  * § 9 Abs 1: „Zur Einsicht in das Hauptbuch und in die zur Urkundensammlung eingereichten Schriftstücke ist jedermann befugt.“
  * § 9 Abs 2 Satz 1: „Von den Eintragungen im Hauptbuch und den zur Urkundensammlung eingereichten Schriftstücken können Auszüge (Ausdrucke) gefordert werden.“
  * § 9 Abs 2 Satz 2: „Der Auszug ist zu beglaubigen, sofern nicht auf die Beglaubigung verzichtet wird.“
  * § 9 Abs 3 Satz 1: „Soweit dies nicht durch Auszüge aus dem Firmenbuch ersichtlich ist, kann der Nachweis, wer der Inhaber einer in das Firmenbuch eingetragenen Firma ist, Behörden gegenüber durch eine Bestätigung des Gerichts über die Eintragung geführt werden.“
  * § 9 Abs 3 Satz 2: „Das Gleiche gilt vom Nachweis der Befugnis zu im Firmenbuch eingetragenen Vertretungen sowie davon, dass bezüglich des Gegenstandes einer Eintragung weitere Eintragungen nicht vorhanden sind oder dass eine bestimmte Eintragung nicht erfolgt ist.“
* **§ 10 UGB:**
  * § 10 Abs 1 Satz 1: „Eintragungen im Firmenbuch gelten mit dem Beginn des Tages ihres Vollzugs (§ 32 Abs. 1 FBG) als bekannt gemacht.“
  * § 10 Abs 1 Satz 2: „Sie sind außerdem in der Ediktsdatei (§ 89j GOG) und, soweit es sich nicht um Eintragungen über Einzelunternehmer oder eingetragene Personengesellschaften handelt, auch im … Amtsblatt zur Wiener Zeitung … zu veröffentlichen.“
  * § 10 Abs 1 Satz 3: „Soweit nicht das Gesetz etwas anderes vorschreibt, werden die Eintragungen ihrem ganzen Inhalt nach veröffentlicht.“
  * § 10 Abs 1a: „Auch sonstige vom Firmenbuchgericht vorzunehmende Veröffentlichungen haben in der Ediktsdatei (§ 89j GOG) und im … Amtsblatt zur Wiener Zeitung … zu erfolgen; mit dem im § 89j Abs. 1 letzter Satz GOG genannten Zeitpunkt gilt die Veröffentlichung als vorgenommen.“
  * § 10 Abs 1b: „Alle Eintragungen und sonstigen Veröffentlichungen sind unverzüglich in die Ediktsdatei aufzunehmen und müssen dort zumindest einen Monat lang abfragbar bleiben.“
  * § 10 Abs 2 Satz 1: „Die Veröffentlichungen im … Amtsblatt zur Wiener Zeitung … sind tunlichst innerhalb eines Zeitraumes von zwei Monaten nach Erteilung der Druckgenehmigung in leicht lesbarer Schrift vorzunehmen; sie können in einer Beilage zum Blatt zusammengefasst werden.“
  * § 10 Abs 2 Satz 2: „Der betroffene Rechtsträger hat das Entgelt für die Veröffentlichung an die Wiener Zeitung GmbH zu bezahlen.“
  * § 10 Abs 2 Satz 3: „Der Bundeskanzler hat durch Verordnung Höchstsätze für diese Entgelte festzusetzen.“
  * § 10 Abs 2 Satz 4: „Diese Höchstsätze müssen sich an marktüblichen Einschaltungskosten orientieren.“
* **§ 11 UGB:**
  * § 11 Abs 1: „Die Anmeldungen zur Eintragung in das Firmenbuch sowie die zur Aufbewahrung bei Gericht bestimmten Zeichnungen von Unterschriften sind in der Regel schriftlich in öffentlich beglaubigter Form einzureichen.“
  * § 11 Abs 2 Satz 1: „Die gleiche Form ist für eine Vollmacht zur Anmeldung erforderlich.“
  * § 11 Abs 2 Satz 2: „Rechtsnachfolger eines Beteiligten haben die Rechtsnachfolge soweit tunlich durch öffentliche Urkunden nachzuweisen.“
  * § 11 Abs 3: „Anmeldungen zum Firmenbuch, die eine unternehmerisch tätige natürliche Person im Sinn des § 8 Abs. 1 unter Verwendung der Funktion E-ID (§§ 4 ff. E-GovG) mit dem dafür von der Justiz zur Verfügung gestellten Online-Formular selbst vornimmt, sowie die einer solchen Anmeldung angeschlossene Zeichnung der Namensunterschrift dieser Person bedürfen nicht der beglaubigten Form.“
* **§ 12 UGB:**
  * § 12 Abs 1: „Liegt die Hauptniederlassung oder der Sitz eines Rechtsträgers im Ausland, so ist der Rechtsträger in das Firmenbuch einzutragen, wenn er im Inland eine Zweigniederlassung hat.“
  * § 12 Abs 2 Satz 1: „Bei der Anmeldung ist das Bestehen des Rechtsträgers als solchen nachzuweisen.“
  * § 12 Abs 2 Satz 2: „In die Anmeldung sind die in das Firmenbuch einzutragenden Tatsachen aufzunehmen.“
  * § 12 Abs 3 Satz 1: „In das Firmenbuch einzutragen sind die Angaben gemäß § 3 FBG sowie die für einen Rechtsträger im FBG vorgesehenen besonderen Eintragungen.“
  * § 12 Abs 3 Satz 2: „Weiters sind in das Firmenbuch die Tätigkeit der Zweigniederlassung, das Personalstatut des Rechtsträgers (§§ 9, 10 IPR-Gesetz, BGBl. Nr. 304/1978), sowie - sofern das Personalstatut eine Registereintragung vorsieht - das Register, bei dem der Rechtsträger geführt wird, und die Nummer der Eintragung in dieses Register einzutragen.“
  * § 12 Abs 3 Satz 3: „Personen, die nicht auf Grund des Gesetzes befugt sind, den Rechtsträger zu vertreten, sind nur dann in das Firmenbuch einzutragen, wenn sich die Vertretungsbefugnis auf die inländische Zweigniederlassung erstreckt.“
  * § 12 Abs 4: „Für die Anmeldungen, Zeichnungen, Einreichungen, Eintragungen und Bekanntmachungen gelten im übrigen, soweit nicht das ausländische Recht Abweichungen nötig macht, sinngemäß die für einen derartigen Rechtsträger bestehenden inländischen Vorschriften.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 7 (0 Treffer), § 8 (0 Treffer), § 9 (0 Treffer), § 10 (0 Treffer), § 11 (2 Treffer),
§ 12 (3 Treffer; keine Abfrage zu den Treffern über zehn nötig). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 11, OGH **RS0132801** (`ECLI:AT:OGH0002:2019:RS0132801`, 6Ob92/19a; 6Ob232/24x; 2026-01-28): »Mit der öffentlich beglaubigten Form des § 11 Abs 1 UGB ist die Beglaubigung durch Gericht oder Notar, nicht aber durch einen Rechtsanwalt gemeint.« Das Modell kennt die Beglaubigungsstelle als Eingabe (`Beglaubigung`, `genuegtOeffentlicheBeglaubigung`, `beglaubigung_rechtsanwalt_genuegt_nicht`).
* § 12, OGH **RS0123719** (`ECLI:AT:OGH0002:2008:RS0123719`, 6Ob232/07x; 2008-05-08): »Allerdings ist nach § 12 Abs 3 UGB bei inländischen Zweigniederlassungen ausländischer Rechtsträger außerdem die Tätigkeit der Zweigniederlassung einzutragen.« Der Rechtssatz sagt, diese Angaben seien zwingend (`eintragungsangaben_zweigniederlassung`).
* Gestrichen, weil sie für die modellierten Rechenregeln nichts beitragen: § 11, OLG **RW0000405** (Mitglieder einer EWIV; Sonderrecht), § 12, OGH **RS0112341** (Rechtsfähigkeit ausländischer juristischer Personen nach dem Gründungsrecht; Kollisionsrecht, nicht modelliert) und **RS0087052** (Rechtspersönlichkeit der Zweigniederlassung nach dem Recht des Sitzstaates; ebenso).

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 8 Abs 3 knüpft die Eintragungspflicht der Gesellschaft bürgerlichen Rechts daran, dass die Gesellschaft „den Schwellenwert des § 189“ überschreitet. Ob damit die Überschreitung im einzelnen Geschäftsjahr (eine Million Euro Umsatzerlöse, für Geschäftsjahre vor 2027 700 000 Euro) oder der Eintritt der Rechtsfolgen nach § 189 Abs 2 gemeint ist (mit Pufferjahr), sagt der Text nicht. Das Modell rechnet beide Lesarten und gibt `offen`, wo sie auseinandergehen (`gesbrEintragung`, `gesbr_lesarten_gehen_auseinander`).
* § 10 Abs 1b verlangt „zumindest einen Monat lang“ Abfragbarkeit. Der Text nennt den Endtag nicht; das Modell rechnet nach § 902 Abs 2 ABGB wie bei den übrigen Fristen des Pakets: Der Tag, der dem Aufnahmetag nach einem Monat entspricht, zählt noch dazu (`abfragbarkeitPflicht`, `abfragbarkeit_grenzen`); die Mindestdauer wird nicht verschoben.
* § 10 Abs 2 Satz 1 („tunlichst innerhalb eines Zeitraumes von zwei Monaten“) nennt keine Regel für ein Ende an einem freien Tag. Das Modell rechnet das rechnerische Ende und das nach `Fristende.Regel.zivilrecht` verschobene und gibt dazwischen `offen` (`veroeffentlichungTunlich`, `tunlich_lesarten`). Das ist hier keine Handlungsfrist des Privatrechts, bei der das Rücken nach OGH 1 Ob 55/13i und RS0017550 feststeht, sondern eine Soll-Frist für die Veröffentlichung im Amtsblatt (Ordnungsfrist einer Stelle); ob Art 5 EuFrÜb für sie gilt, ist nicht entschieden, die zwei Lesarten bleiben (`endeBeiderLesarten`).
* § 11 Abs 1 („in der Regel“) nennt die Ausnahmen nicht abschließend; das Modell gibt außerhalb von Abs 3 `offen`, wenn eine andere Vorschrift eine Ausnahme vorsehen könnte (`beglaubigungErforderlich`).

## Befunde

* **Einzelunternehmer (§ 8 Abs 1; `einzelunternehmer_beispiele`, `eintragung_nach_schwellenueberschreitung`):** Pflicht zur Eintragung hat, wer nach § 189 rechnungslegungspflichtig ist, sonst besteht ein Recht. Nur die Eintragung eines Berechtigten ist auf Antrag zu löschen; bei einer Pflichteintragung bleibt der Antrag ohne Folge nach § 8, aber nicht „verboten“ (`loeschung_grenzen`).
* **Gesellschaft bürgerlichen Rechts (§ 8 Abs 3; `gesbr_beispiele`):** Pflicht erst bei mehreren Personen und überschrittener Schwelle; eine Person allein ist keine „Gesellschaft“ im Sinn der Vorschrift.
* **Einsicht und Auszug (§ 9; `einsicht_beispiele`, `bestaetigung_nur_wenn_nicht_ersichtlich`):** Hauptbuch und Urkundensammlung sind für jedermann einsehbar; das gilt für andere Teile des Firmenbuchs nicht aus § 9 Abs 1 (offen). Der Auszug ist beglaubigt, wenn nicht verzichtet wird (`auszug_beglaubigt_grenzen`).
* **Bekanntmachung (§ 10; `bekannt_grenzen`, `veroeffentlichung_beispiele`, `sonstige_veroeffentlichung_immer_amtsblatt`):** Die Eintragung gilt mit dem Beginn des Vollzugstages als bekannt gemacht, am Vortag nicht. Das Amtsblatt entfällt nur bei Einzelunternehmern und eingetragenen Personengesellschaften, sonstige Veröffentlichungen gehen immer in beide Medien.
* **Höchstsätze (§ 10 Abs 2 Satz 3 und 4; `entgelt_grenzen`):** Der Höchstsatz kommt aus der Verordnung (Parameter); das Entgelt darf ihn erreichen, nicht überschreiten. Ob der Höchstsatz marktüblich ist, bleibt eine Wertung (`hoechstsatzMarktueblichW`).
* **Anmeldung (§ 11; `beglaubigung_beispiele`):** Die E-ID-Anmeldung mit Online-Formular durch die unternehmerisch tätige natürliche Person selbst braucht keine Beglaubigung; schon eine Vertretung, ein anderer Kanal oder eine Person, die nicht nach § 8 Abs 1 unternehmerisch tätig ist, nimmt die Ausnahme weg. Die Vollmacht braucht dieselbe Form wie die Anmeldung; das Modell gibt `offen`, wenn eine andere Ausnahme offen ist (`vollmachtForm`).
* **Zweigniederlassung (§ 12; `eintragungspflicht_zweigniederlassung_grenzen`, `eintragungsangaben_zweigniederlassung`):** Der ausländische Rechtsträger wird nur eingetragen, wenn er im Inland eine Zweigniederlassung hat; die Tätigkeit der Zweigniederlassung ist immer einzutragen, ein Register nur, wenn das Personalstatut eines vorsieht, eine nicht kraft Gesetzes vertretungsbefugte Person nur dann, wenn sich ihre Vertretungsbefugnis auf die Zweigniederlassung erstreckt (`vertreterEinzutragen`: sonst ausgeschlossen, sonst `offen`, weil die Pflicht selbst aus § 3 FBG käme).

**Annahmen:**
* Tage sind Tagesnummern (`AVG.Fristen.Tag`), Datumsrechnung nach `Grundlagen.Datum`.
* Die Regel für ein Fristende an einem freien Tag ist `Fristende.Regel.zivilrecht` mit dem Kalender des Aufrufers (`Fristende.argKalender`); die Norm nennt keine.
* Der Schwellenwert des § 8 Abs 3 ist der des § 189 (`Rechnungslegung.schwelleCent`), und zwar der für das Geschäftsjahr der Umsatzerlöse.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 99 Mutanten, 93 gültig, 90 getötet, 3 überlebt, 6 ungültig (Fehler in einer Definition).
* Überlebende: `vollmachtForm`, je eines der drei Felder `selbstDurchNatuerlichePerson`, `mitEid`, `mitOnlineFormular` von `false` auf `true`: gleichwertig, weil `beglaubigungErforderlich` die Ausnahme nur bei allen drei zugleich gewährt (Abs 3). Der Mutant mit allen dreien bricht den Satz mit `vollmachtForm .nein = .beglaubigt`.
* Satz ohne brechenden Mutanten: `marktueblich_voreinstellung_offen` (Zugriffsfunktion `hoechstsatzMarktueblichW`, Handmutant unten).
* Definitionen ohne gültigen Mutanten: `endeBeiderLesarten` (Handmutant `Ende.aus nominal nominal`: GETÖTET durch `tunlich_lesarten`), `hoechstsatzMarktueblichW` (Handmutant Ergebnis immer `.offen`: GETÖTET durch `marktueblich_voreinstellung_offen`).

`tools/mutiere.py` (30. Dezember 2026, nur `gesbrEintragung`): 13 Mutanten, 11 gültig, 11 getötet, 2 ungültig.

## Kundmachung auf EVI

**Heute:** § 6 Abs 1 Satz 1 WZEVI-Gesetz (`NOR40252952`): „Die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben anstelle dieses Mediums auf EVI zu erfolgen.“ (seit 1. Juli 2023, § 12 Abs 1 und 2, `NOR40269681`). EVI ist die Elektronische Verlautbarungs- und Informationsplattform des Bundes. Wo § 10 UGB ‚Amtsblatt zur Wiener Zeitung‘ sagt, ist heute auf EVI zu veröffentlichen; die Bezeichnung ‚Amtsblatt‘ im Modell folgt dem Gesetzeswortlaut.

## Nicht modelliert

* @nicht-modelliert p7/t1: Organisationsnorm (die Führung des Firmenbuchs durch die Gerichte); die Zuständigkeit im Einzelnen (§ 120 JN, FBG) steht nicht im Text und ist nicht gelesen.
* @nicht-modelliert p8/abs2: Verweisnorm ohne eigene Voraussetzung: Die Eintragung anderer Rechtsträger regeln deren Sonderbestimmungen.
* @nicht-modelliert p9/abs4: aufgehoben (BGBl. I Nr. 120/2005), kein Text.
* @nicht-modelliert p10/abs2/satz2: Zahlungspflicht des Rechtsträgers an die Wiener Zeitung GmbH; ein Betrag kommt hier nicht vor (der Höchstsatz steht in Satz 3 und 4), der Schuldner ist nur benannt.
* @nicht-modelliert p12/abs4: Verweis auf die für einen derartigen Rechtsträger bestehenden inländischen Vorschriften (sinngemäß); sie stehen in den Modulen zu diesen Rechtsträgern.
* Die Aufnahme „unverzüglich“ in die Ediktsdatei (§ 10 Abs 1b erster Halbsatz; Wertung, nicht entschieden) und der Zeitpunkt des § 89j Abs 1 letzter Satz GOG (§ 10 Abs 1a, nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 12 UGB (Firmenbuch, Einsicht, Veröffentlichung, öffentliche Beglaubigung, Zweigniederlassung), OGH RS0132801, RS0123719 | `einzelunternehmer_beispiele`, `eintragung_nach_schwellenueberschreitung`, `loeschung_grenzen`, `gesbr_beispiele`, `gesbr_lesarten_gehen_auseinander`, `einsicht_beispiele`

namespace AustrianLawLean.UGB.FirmenbuchFuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## Hilfsbaustein: Fristende mit beiden Lesarten -/

/-- Das Ende einer nach Monaten bestimmten Frist mit beiden Lesarten: Lesart 1 ist das rechnerische Ende (keine Verschiebung), Lesart 2 das nach der
    Regel `r` verschobene Ende (späteste Annahme zum Karfreitag); gehen beide auseinander, ist das Ende `offen` (`Fristende.Ende`). Für Fristen, bei
    denen die Norm eine Verschiebung nicht regelt. -/
def endeBeiderLesarten (r : Regel) (k : Fristkalender) (nominal : Tag) : Ende :=
  Ende.aus nominal ((r.ende k nominal).spaet)

/-! ## § 8: Eintragung -/

/-- Die Rechtsstellung eines Einzelunternehmers zur Eintragung (§ 8 Abs 1). -/
inductive Eintragung where
  /-- § 8 Abs 1 Satz 1: Pflicht zur Eintragung. -/
  | pflicht
  /-- § 8 Abs 1 Satz 2: Recht zur Eintragung („dazu berechtigt“). -/
  | berechtigt
  deriving DecidableEq, Repr

/-- Unternehmerisch tätige natürliche Personen, die nach § 189 der Rechnungslegungspflicht unterliegen, müssen sich eintragen lassen; andere
    Einzelunternehmer dürfen. `rechnungslegungspflichtig` ist das Ergebnis von `Rechnungslegung.rechnungslegungspflichtig`.
    @key p8/abs1/satz1
    @key p8/abs1/satz2 -/
def einzelunternehmer (rechnungslegungspflichtig : Bool) : Eintragung :=
  if rechnungslegungspflichtig then .pflicht else .berechtigt

/-- Ob eine Eintragung auf Antrag zu löschen ist. -/
inductive Loeschung where
  /-- § 8 Abs 1 Satz 3: zu löschen. -/
  | zuLoeschen
  /-- § 8 Abs 1 Satz 3 sagt dazu nichts (keine freiwillige Eintragung oder kein Antrag). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Satz 3: Eine freiwillige Eintragung (Eintragung eines Berechtigten) ist auf Antrag wieder zu löschen. Für eine Pflichteintragung und
    ohne Antrag sagt die Vorschrift nichts (`nichtGeregelt`, kein Umkehrschluss).
    @key p8/abs1/satz3 -/
def loeschungAufAntrag (art : Eintragung) (antrag : Bool) : Loeschung :=
  if art = .berechtigt && antrag then .zuLoeschen else .nichtGeregelt

/-- Ergebnis zu § 8 Abs 3. -/
inductive GesbrErgebnis where
  /-- Die Gesellschafter sind verpflichtet, die Gesellschaft als OG oder KG eintragen zu lassen. -/
  | pflicht
  /-- Keine Pflicht nach § 8 Abs 3 (die Vorschrift sagt nichts dazu, ob anderswo eine besteht). -/
  | keinePflichtNachAbs3
  /-- Die Lesarten zum Schwellenwert gehen auseinander. -/
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 3: Mehrere Personen betreiben ein Unternehmen als Gesellschaft bürgerlichen Rechts und die Gesellschaft überschreitet den Schwellenwert des § 189.
    Lesart A: Umsatzerlöse des Geschäftsjahres, das am `gjBeginn` beginnt, über der Schwelle (`Rechnungslegung.schwelleCent`); Lesart B: die Rechtsfolgen des § 189 treten ein
    (`pflichtNach189`, mit Pufferjahr nach § 189 Abs 2). Beide gleich: Pflicht oder keine Pflicht; sonst `offen`. Eine Person allein ist keine „mehrere Personen“.
    @key p8/abs3 -/
def gesbrEintragung (gjBeginn : Datum) (personen umsatzCent : Nat) (pflichtNach189 : Bool) : GesbrErgebnis :=
  if personen < 2 then .keinePflichtNachAbs3
  else
    let a := decide (Rechnungslegung.schwelleCent gjBeginn < umsatzCent)
    if a && pflichtNach189 then .pflicht
    else if !a && !pflichtNach189 then .keinePflichtNachAbs3
    else .offen

/-! ## § 9: Einsicht, Auszug, Bestätigung -/

/-- Teile des Firmenbuchs. -/
inductive Bestandteil where
  /-- Hauptbuch. -/
  | hauptbuch
  /-- Zur Urkundensammlung eingereichte Schriftstücke. -/
  | urkundensammlung
  /-- Alles andere: § 9 Abs 1 und 2 sagen dazu nichts. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Zur Einsicht in das Hauptbuch und die Urkundensammlung ist jedermann befugt (`some true`); für sonstige Teile sagt die Vorschrift nichts (`none`).
    @key p9/abs1 -/
def einsichtJedermann : Bestandteil → Option Bool
  | .hauptbuch => some true
  | .urkundensammlung => some true
  | .sonstiger => none

/-- § 9 Abs 2 Satz 1: Auszüge (Ausdrucke) können vom Hauptbuch und von der Urkundensammlung gefordert werden; für sonstige Teile sagt die Vorschrift nichts.
    @key p9/abs2/satz1 -/
def auszugVerlangbar : Bestandteil → Option Bool
  | .hauptbuch => some true
  | .urkundensammlung => some true
  | .sonstiger => none

/-- § 9 Abs 2 Satz 2: Der Auszug ist zu beglaubigen, sofern nicht auf die Beglaubigung verzichtet wird.
    @key p9/abs2/satz2 -/
def auszugBeglaubigen (verzicht : Bool) : Bool := !verzicht

/-- § 9 Abs 3 Satz 1 und 2: Soweit etwas nicht durch Auszüge ersichtlich ist (Inhaber der Firma, Vertretungsbefugnis, Fehlen weiterer oder bestimmter Eintragungen),
    kann der Nachweis Behörden gegenüber durch eine Bestätigung des Gerichts geführt werden (`some true`). Ist es durch Auszüge ersichtlich, sagt die Vorschrift
    nichts über die Bestätigung (`none`, kein Umkehrschluss aus „kann“).
    @key p9/abs3/satz1
    @key p9/abs3/satz2 -/
def bestaetigungAlsNachweis (ausAuszugErsichtlich : Bool) : Option Bool :=
  if ausAuszugErsichtlich then none else some true

/-! ## § 10: Veröffentlichungen -/

/-- § 10 Abs 1 Satz 1: Eine Eintragung gilt mit dem Beginn des Tages ihres Vollzugs als bekannt gemacht; `t` ist der betrachtete Tag.
    @key p10/abs1/satz1 -/
def alsBekanntGemacht (vollzugstag t : Tag) : Bool := decide (vollzugstag ≤ t)

/-- **§ 10 Abs 1 UGB, beide Fassungen:** Der Tag, an dem eine Eintragung als bekanntgemacht gilt, für Fristen, die daran anknüpfen. Ab dem
    1. Dezember 2022 der Vollzugstag (`NOR40248500`); davor der Tag der Bekanntmachung in der Ediktsdatei (`NOR40069782`: „Mit dem im § 89j Abs. 1
    letzter Satz GOG genannten Zeitpunkt gilt die Bekanntmachung als vorgenommen“), den man angeben muss. Ohne diesen Tag oder mit einem Tag vor dem
    Vollzug keine Antwort (`none`).
    @key p10/abs1/satz1 -/
def bekanntmachungstag10 (vollzug : Datum) (ediktsdatei : Option Datum) : Option Datum :=
  if Datum.lt vollzug ⟨2022, 12, 1⟩ then ediktsdatei.bind (fun b => if Datum.lt b vollzug then none else some b) else some vollzug

/-- Vor dem 1. Dezember 2022 zählt die Ediktsdatei, seither der Vollzug. -/
theorem bekanntmachungstag10_grenzen :
    bekanntmachungstag10 ⟨2012, 7, 5⟩ (some ⟨2012, 7, 20⟩) = some ⟨2012, 7, 20⟩ ∧ bekanntmachungstag10 ⟨2012, 7, 5⟩ (some ⟨2012, 7, 5⟩) = some ⟨2012, 7, 5⟩ ∧
      bekanntmachungstag10 ⟨2012, 7, 5⟩ (some ⟨2012, 7, 4⟩) = none ∧ bekanntmachungstag10 ⟨2022, 11, 30⟩ none = none ∧
      bekanntmachungstag10 ⟨2022, 12, 1⟩ none = some ⟨2022, 12, 1⟩ ∧ bekanntmachungstag10 ⟨2026, 8, 10⟩ (some ⟨2026, 9, 1⟩) = some ⟨2026, 8, 10⟩ := by decide

/-- Art des Rechtsträgers für die Veröffentlichung (§ 10 Abs 1 Satz 2). -/
inductive Traeger where
  /-- Einzelunternehmer. -/
  | einzelunternehmer
  /-- Eingetragene Personengesellschaft. -/
  | eingetragenePersonengesellschaft
  /-- Jeder andere Rechtsträger. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wohin zu veröffentlichen ist. -/
structure Medien where
  /-- Ediktsdatei (§ 89j GOG). -/
  ediktsdatei : Bool
  /-- „Amtsblatt zur Wiener Zeitung“. -/
  amtsblatt : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Satz 2: Eintragungen sind in der Ediktsdatei und, soweit sie nicht Einzelunternehmer oder eingetragene Personengesellschaften betreffen, auch im
    „Amtsblatt zur Wiener Zeitung“ zu veröffentlichen.
    @key p10/abs1/satz2 -/
def eintragungVeroeffentlichung : Traeger → Medien
  | .einzelunternehmer => ⟨true, false⟩
  | .eingetragenePersonengesellschaft => ⟨true, false⟩
  | .sonstiger => ⟨true, true⟩

/-- § 10 Abs 1a: Sonstige vom Firmenbuchgericht vorzunehmende Veröffentlichungen erfolgen in der Ediktsdatei und im Amtsblatt (ohne die Ausnahme des Satzes 2 von
    Abs 1). Der Zeitpunkt, mit dem die Veröffentlichung als vorgenommen gilt (§ 89j Abs 1 letzter Satz GOG), ist nicht modelliert.
    @key p10/abs1a -/
def sonstigeVeroeffentlichung : Medien := ⟨true, true⟩

/-- Umfang der Veröffentlichung (§ 10 Abs 1 Satz 3). -/
inductive Umfang where
  /-- Die Eintragung wird ihrem ganzen Inhalt nach veröffentlicht. -/
  | ganzerInhalt
  /-- Das Gesetz schreibt etwas anderes vor; der Umfang folgt dieser Vorschrift. -/
  | nachSondervorschrift
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Satz 3: Soweit das Gesetz nichts anderes vorschreibt, wird der ganze Inhalt veröffentlicht.
    @key p10/abs1/satz3 -/
def veroeffentlichungsumfang (gesetzAnders : Bool) : Umfang :=
  if gesetzAnders then .nachSondervorschrift else .ganzerInhalt

/-- Was § 10 Abs 1b zur Abfragbarkeit verlangt. -/
inductive Pflicht where
  /-- Die Eintragung muss abfragbar sein. -/
  | abfragbar
  /-- Die Vorschrift verlangt nichts mehr. -/
  | keineBindung
  deriving DecidableEq, Repr

/-- § 10 Abs 1b zweiter Halbsatz: Aufgenommene Eintragungen müssen „zumindest einen Monat lang“ abfragbar bleiben. Die Frist wird nach § 902 Abs 2 ABGB wie die übrigen Fristen dieses Pakets gerechnet: Sie endet mit
    Ablauf des Tages, der nach Monaten dem Tag der Aufnahme entspricht (`Datum.plusMonate aufnahme 1`); an diesem Tag besteht die Pflicht noch, danach verlangt die Vorschrift nichts mehr (`keineBindung`; „zumindest“ sagt
    nichts über die Zeit danach). Vor der Aufnahme ist nichts abfragbar, die Aufnahme selbst ist offen (`unverzueglich`, nicht modelliert), hier `keineBindung`. Mindestdauer: keine Verschiebung.
    @key p10/abs1b -/
def abfragbarkeitPflicht (aufnahme t : Datum) : Pflicht :=
  if Datum.lt t aufnahme then .keineBindung
  else if Datum.le t (Datum.plusMonate aufnahme 1) then .abfragbar
  else .keineBindung

/-- § 10 Abs 2 Satz 1: Die Veröffentlichung im Amtsblatt soll „tunlichst“ innerhalb von zwei Monaten nach Erteilung der Druckgenehmigung erfolgen. `ja` bis zum rechnerischen Ende,
    `nein` nach dem spätesten verschobenen Ende, dazwischen `offen` (keine Regel der Norm). Eine Soll-Vorschrift: `nein` heißt Überschreitung, nicht Nichtigkeit.
    @key p10/abs2/satz1 -/
def veroeffentlichungTunlich (k : Fristkalender) (druckgenehmigung veroeffentlichung : Datum) : Wertung :=
  (endeBeiderLesarten Regel.zivilrecht k (Datum.plusMonate druckgenehmigung 2).toTag).rechtzeitig veroeffentlichung.toTag

/-- Der vom Bundeskanzler zu verordnende Höchstsatz für das Entgelt (Satz 3 und 4). Der Betrag kommt aus der Verordnung (Parameter, in Cent). -/
structure Hoechstsatz where
  /-- Höchstsatz in Cent (Verordnung des Bundeskanzlers). -/
  cent : Nat
  /-- Satz 4: Orientiert sich der Höchstsatz an marktüblichen Einschaltungskosten? (Wertung.) -/
  marktueblich : Wertung := .offen

/-- § 10 Abs 2 Satz 3: Das Entgelt darf den verordneten Höchstsatz nicht überschreiten.
    @key p10/abs2/satz3 -/
def entgeltInnerhalbHoechstsatz (h : Hoechstsatz) (entgeltCent : Nat) : Bool := decide (entgeltCent ≤ h.cent)

/-- § 10 Abs 2 Satz 4: Die Höchstsätze müssen sich an marktüblichen Einschaltungskosten orientieren (Wertung des Aufrufers, `offen` ohne Angabe).
    @key p10/abs2/satz4 -/
def hoechstsatzMarktueblichW (h : Hoechstsatz) : Wertung := h.marktueblich

/-! ## § 11: Anmeldungen -/

/-- Wer eine Anmeldung beglaubigt hat (`RS0132801`). -/
inductive Beglaubigung where
  | gericht
  | notar
  | rechtsanwalt
  | keine
  deriving DecidableEq, Repr

/-- § 11 Abs 1 (öffentlich beglaubigte Form) nach `RS0132801`: Beglaubigung durch Gericht oder Notar, nicht durch einen Rechtsanwalt. -/
def genuegtOeffentlicheBeglaubigung : Beglaubigung → Bool
  | .gericht => true
  | .notar => true
  | .rechtsanwalt => false
  | .keine => false

/-- Eine Anmeldung zum Firmenbuch (Tatsachen, keine stillen Voreinstellungen). -/
structure Anmeldung where
  /-- Die Anmeldung nimmt eine unternehmerisch tätige natürliche Person im Sinn des § 8 Abs 1 selbst vor. -/
  selbstDurchNatuerlichePerson : Bool
  /-- Mit der Funktion E-ID (§§ 4 ff. E-GovG). -/
  mitEid : Bool
  /-- Mit dem von der Justiz zur Verfügung gestellten Online-Formular. -/
  mitOnlineFormular : Bool
  /-- Ob eine andere Vorschrift eine Ausnahme von der beglaubigten Form vorsieht („in der Regel“). Voreinstellung: offen. -/
  andereAusnahme : Wertung := .offen

/-- Ob die beglaubigte Form erforderlich ist. -/
inductive Form where
  /-- Öffentlich beglaubigte Form erforderlich. -/
  | beglaubigt
  /-- Nicht erforderlich (Abs 3). -/
  | nichtErforderlich
  /-- Offen: die Regel („in der Regel“) hat Ausnahmen, die der Text nicht nennt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 1 und 3: In der Regel öffentlich beglaubigte Form; keine Beglaubigung bei der selbst vorgenommenen E-ID-Anmeldung mit Online-Formular. Feststehend (Abs 3)
    schlägt offen; sonst `beglaubigt`, wenn eine andere Ausnahme feststeht oder ausgeschlossen ist: `nein` heißt keine andere Ausnahme, also die Regel; `ja` oder
    `offen` lässt das Ergebnis offen, denn der Text sagt nicht, welche Form dann gilt.
    @key p11/abs1
    @key p11/abs3 -/
def beglaubigungErforderlich (a : Anmeldung) : Form :=
  if a.selbstDurchNatuerlichePerson && a.mitEid && a.mitOnlineFormular then .nichtErforderlich
  else match a.andereAusnahme with
    | .nein => .beglaubigt
    | _ => .offen

/-- § 11 Abs 2 Satz 1: Für eine Vollmacht zur Anmeldung ist die gleiche Form erforderlich. Die Ausnahme des Abs 3 gilt nur für die Anmeldung durch die Person selbst,
    nicht für die Vollmacht (wer bevollmächtigt, meldet nicht „selbst“ an).
    @key p11/abs2/satz1 -/
def vollmachtForm (andereAusnahme : Wertung) : Form :=
  beglaubigungErforderlich
    { selbstDurchNatuerlichePerson := false, mitEid := false, mitOnlineFormular := false, andereAusnahme := andereAusnahme }

/-- Nachweis der Rechtsnachfolge. -/
inductive Nachweis where
  /-- Durch öffentliche Urkunden. -/
  | oeffentlicheUrkunden
  /-- Andere Nachweise: der Text sagt nicht, welche. -/
  | andererNachweisUngeregelt
  /-- Offen: ob Urkunden „tunlich“ sind, steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2: Rechtsnachfolger haben die Rechtsnachfolge „soweit tunlich“ durch öffentliche Urkunden nachzuweisen (`tunlich` ist eine Wertung).
    @key p11/abs2/satz2 -/
def rechtsnachfolgeNachweis : Wertung → Nachweis
  | .ja => .oeffentlicheUrkunden
  | .nein => .andererNachweisUngeregelt
  | .offen => .offen

/-! ## § 12: Zweigniederlassungen ausländischer Rechtsträger -/

/-- § 12 Abs 1: Hat ein Rechtsträger mit Hauptniederlassung oder Sitz im Ausland im Inland eine Zweigniederlassung, ist er einzutragen.
    @key p12/abs1 -/
def eintragungspflichtZweigniederlassung (hauptniederlassungOderSitzImAusland zweigniederlassungImInland : Bool) : Bool :=
  hauptniederlassungOderSitzImAusland && zweigniederlassungImInland

/-- Angaben, die einzutragen sind (§ 12 Abs 3). -/
inductive Angabe where
  /-- Angaben nach § 3 FBG und die für einen Rechtsträger im FBG vorgesehenen besonderen Eintragungen (Satz 1). -/
  | angabenNachFbg
  /-- Die Tätigkeit der Zweigniederlassung (Satz 2). -/
  | taetigkeit
  /-- Das Personalstatut des Rechtsträgers (Satz 2). -/
  | personalstatut
  /-- Das Register und die Nummer der Eintragung, sofern das Personalstatut eine Registereintragung vorsieht (Satz 2). -/
  | registerUndNummer
  deriving DecidableEq, Repr

/-- Welche Angaben einzutragen sind. `personalstatutSiehtRegisterVor`: Das Personalstatut sieht eine Registereintragung vor.
    @key p12/abs3/satz1
    @key p12/abs3/satz2 -/
def eintragungsangaben (personalstatutSiehtRegisterVor : Bool) : List Angabe :=
  [.angabenNachFbg, .taetigkeit, .personalstatut] ++ (if personalstatutSiehtRegisterVor then [.registerUndNummer] else [])

/-- § 12 Abs 3 Satz 3: Personen, die nicht auf Grund des Gesetzes befugt sind, den Rechtsträger zu vertreten, sind „nur dann“ einzutragen, wenn sich die Vertretungsbefugnis auf die inländische Zweigniederlassung
    erstreckt. Das ist eine notwendige Bedingung: Erstreckt sie sich nicht, ist die Eintragung ausgeschlossen (`nein`); erstreckt sie sich, folgt die Eintragung nicht aus dieser Vorschrift (die Pflicht
    käme aus § 3 FBG, nicht gelesen): `offen`.
    @key p12/abs3/satz3 -/
def vertreterEinzutragen (befugnisErstrecktSichAufZweigniederlassung : Bool) : Wertung :=
  if befugnisErstrecktSichAufZweigniederlassung then .offen else .nein

/-- § 12 Abs 2 Satz 1 und 2: Bei der Anmeldung ist das Bestehen des Rechtsträgers als solchen nachzuweisen, und die einzutragenden Tatsachen sind aufzunehmen. -/
structure ZweigniederlassungAnmeldung where
  /-- Das Bestehen des Rechtsträgers als solchen ist nachgewiesen (Satz 1). -/
  bestehenNachgewiesen : Bool
  /-- Die einzutragenden Tatsachen (nach Abs 3) stehen in der Anmeldung (Satz 2). -/
  tatsachenAufgenommen : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Eine Anmeldung ist vollständig, wenn beides erfüllt ist; sonst fehlt etwas (kein Urteil über das Verfahren der Beanstandung).
    @key p12/abs2/satz1
    @key p12/abs2/satz2 -/
def anmeldungVollstaendig (a : ZweigniederlassungAnmeldung) : Bool := a.bestehenNachgewiesen && a.tatsachenAufgenommen

/-! ## Sätze -/

/-- Einzelunternehmer: Pflicht bei Rechnungslegungspflicht, sonst Recht. -/
theorem einzelunternehmer_beispiele :
    einzelunternehmer true = .pflicht ∧ einzelunternehmer false = .berechtigt := by decide

/-- Überschreitet ein Einzelunternehmer (Z 3 des § 189) die Schwelle in zwei Jahren in Folge (Jahre 1 und 2), besteht im vierten Geschäftsjahr die Rechnungslegungspflicht
    und damit die Pflicht zur Eintragung (`Rechnungslegung.zwei_jahre_pflicht_im_vierten`); im dritten Jahr (Pufferjahr) nur das Recht. -/
theorem eintragung_nach_schwellenueberschreitung :
    (Rechnungslegung.pflicht ⟨2026, 1, 1⟩ Rechnungslegung.zweiJahre 4).map
      (fun p => einzelunternehmer (Rechnungslegung.rechnungslegungspflichtig .sonstigerUnternehmer p)) = some .pflicht ∧
    (Rechnungslegung.pflicht ⟨2026, 1, 1⟩ Rechnungslegung.zweiJahre 3).map
      (fun p => einzelunternehmer (Rechnungslegung.rechnungslegungspflichtig .sonstigerUnternehmer p)) = some .berechtigt := by
  decide

/-- Löschung auf Antrag: nur bei freiwilliger Eintragung und Antrag; bei Pflichteintragung oder ohne Antrag sagt § 8 Abs 1 Satz 3 nichts. -/
theorem loeschung_grenzen :
    loeschungAufAntrag .berechtigt true = .zuLoeschen ∧ loeschungAufAntrag .berechtigt false = .nichtGeregelt ∧
    loeschungAufAntrag .pflicht true = .nichtGeregelt ∧ loeschungAufAntrag .pflicht false = .nichtGeregelt := by decide

/-- Gesellschaft bürgerlichen Rechts: Pflicht bei zwei Personen, Umsatz knapp über der Schwelle und Pflicht nach § 189; eine Person allein nicht; genau 700 000 Euro
    sind keine Überschreitung (Lesart A). -/
theorem gesbr_beispiele :
    gesbrEintragung ⟨2026, 1, 1⟩ 2 70000001 true = .pflicht ∧ gesbrEintragung ⟨2026, 1, 1⟩ 1 70000001 true = .keinePflichtNachAbs3 ∧
    gesbrEintragung ⟨2026, 1, 1⟩ 2 70000000 false = .keinePflichtNachAbs3 ∧ gesbrEintragung ⟨2026, 1, 1⟩ 3 10000000 false = .keinePflichtNachAbs3 ∧
    gesbrEintragung ⟨2027, 1, 1⟩ 2 100000001 true = .pflicht ∧ gesbrEintragung ⟨2027, 1, 1⟩ 2 100000000 false = .keinePflichtNachAbs3 := by decide

/-- Die Lesarten gehen auseinander: Überschreitung im Geschäftsjahr ohne Rechtsfolgen nach § 189 Abs 2 (Pufferjahr) und umgekehrt (Pflicht dauert an, Umsatz
    im Jahr darunter). -/
theorem gesbr_lesarten_gehen_auseinander :
    gesbrEintragung ⟨2026, 1, 1⟩ 2 70000001 false = .offen ∧ gesbrEintragung ⟨2026, 1, 1⟩ 2 70000000 true = .offen := by decide

/-- Einsicht und Auszug für Hauptbuch und Urkundensammlung; für sonstige Teile schweigt § 9 (`none`, nicht `some false`). -/
theorem einsicht_beispiele :
    einsichtJedermann .hauptbuch = some true ∧ einsichtJedermann .urkundensammlung = some true ∧ einsichtJedermann .sonstiger = none ∧
    auszugVerlangbar .hauptbuch = some true ∧ auszugVerlangbar .urkundensammlung = some true ∧ auszugVerlangbar .sonstiger = none := by decide

/-- Der Auszug ist beglaubigt, wenn nicht verzichtet wird; bei Verzicht nicht. -/
theorem auszug_beglaubigt_grenzen : auszugBeglaubigen false = true ∧ auszugBeglaubigen true = false := by decide

/-- Eine Bestätigung ist als Nachweis möglich, wenn der Umstand nicht aus Auszügen ersichtlich ist; sonst sagt die Vorschrift nichts. -/
theorem bestaetigung_nur_wenn_nicht_ersichtlich :
    bestaetigungAlsNachweis false = some true ∧ bestaetigungAlsNachweis true = none := by decide

/-- Grenzfälle der Bekanntmachung: am Vollzugstag selbst gilt die Eintragung als bekannt gemacht, am Vortag nicht. -/
theorem bekannt_grenzen :
    alsBekanntGemacht 100 100 = true ∧ alsBekanntGemacht 100 99 = false ∧ alsBekanntGemacht 100 101 = true := by decide

/-- Einzelunternehmer und eingetragene Personengesellschaften erscheinen nicht im Amtsblatt; jeder andere Rechtsträger doch; die Ediktsdatei immer. -/
theorem veroeffentlichung_beispiele :
    eintragungVeroeffentlichung .einzelunternehmer = ⟨true, false⟩ ∧
    eintragungVeroeffentlichung .eingetragenePersonengesellschaft = ⟨true, false⟩ ∧
    eintragungVeroeffentlichung .sonstiger = ⟨true, true⟩ := by decide

/-- Sonstige Veröffentlichungen gehen immer in beide Medien. -/
theorem sonstige_veroeffentlichung_immer_amtsblatt :
    sonstigeVeroeffentlichung.amtsblatt = true ∧ sonstigeVeroeffentlichung.ediktsdatei = true := by decide

/-- Umfang: ganzer Inhalt, wenn das Gesetz nichts anderes vorschreibt. -/
theorem veroeffentlichungsumfang_beispiele :
    veroeffentlichungsumfang false = .ganzerInhalt ∧ veroeffentlichungsumfang true = .nachSondervorschrift := by decide

/-- Abfragbarkeit, beidseitig: Aufnahme 10. 1. 2027: am 9. Jänner keine Bindung, bis einschließlich 10. Februar abfragbar, ab 11. Februar keine Bindung. -/
theorem abfragbarkeit_grenzen :
    abfragbarkeitPflicht ⟨2027, 1, 10⟩ ⟨2027, 1, 9⟩ = .keineBindung ∧
    abfragbarkeitPflicht ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ = .abfragbar ∧
    abfragbarkeitPflicht ⟨2027, 1, 10⟩ ⟨2027, 2, 9⟩ = .abfragbar ∧
    abfragbarkeitPflicht ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ = .abfragbar ∧
    abfragbarkeitPflicht ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ = .keineBindung := by decide +kernel

/-- Die zwei Lesarten der Zweimonatsfrist: Druckgenehmigung am 5. 10. 2026 (Montag), rechnerisches Ende Samstag, 5. 12. 2026. Bis dahin `ja`; am Montag, 7. 12. 2026 (verschoben)
    `offen` (spätestes Ende); am 8. 12. 2026 `nein`. -/
theorem tunlich_lesarten :
    veroeffentlichungTunlich (Fristende.argKalender) ⟨2026, 10, 5⟩ ⟨2026, 12, 4⟩ = .ja ∧
    veroeffentlichungTunlich (Fristende.argKalender) ⟨2026, 10, 5⟩ ⟨2026, 12, 5⟩ = .ja ∧
    veroeffentlichungTunlich (Fristende.argKalender) ⟨2026, 10, 5⟩ ⟨2026, 12, 6⟩ = .offen ∧
    veroeffentlichungTunlich (Fristende.argKalender) ⟨2026, 10, 5⟩ ⟨2026, 12, 7⟩ = .offen ∧
    veroeffentlichungTunlich (Fristende.argKalender) ⟨2026, 10, 5⟩ ⟨2026, 12, 8⟩ = .nein := by decide +kernel

/-- Höchstsatz: das Entgelt darf ihn erreichen (`≤`), nicht überschreiten. -/
theorem entgelt_grenzen :
    entgeltInnerhalbHoechstsatz ⟨10000, .offen⟩ 10000 = true ∧ entgeltInnerhalbHoechstsatz ⟨10000, .offen⟩ 10001 = false ∧
    entgeltInnerhalbHoechstsatz ⟨10000, .offen⟩ 0 = true := by decide

/-- Die Marktüblichkeit des Höchstsatzes ist eine Wertung des Aufrufers; ohne Angabe bleibt sie offen und entscheidet nichts über das Entgelt. -/
theorem marktueblich_voreinstellung_offen :
    hoechstsatzMarktueblichW ⟨10000, .offen⟩ = .offen ∧ hoechstsatzMarktueblichW ⟨10000, .nein⟩ = .nein := by decide

/-- Beglaubigung nach `RS0132801`: Gericht und Notar genügen, Rechtsanwalt nicht. -/
theorem beglaubigung_rechtsanwalt_genuegt_nicht :
    genuegtOeffentlicheBeglaubigung .gericht = true ∧ genuegtOeffentlicheBeglaubigung .notar = true ∧
    genuegtOeffentlicheBeglaubigung .rechtsanwalt = false ∧ genuegtOeffentlicheBeglaubigung .keine = false := by decide

/-- Die Ausnahme des Abs 3 verlangt alles zugleich: Person selbst, E-ID und Online-Formular; fehlt eines, greift die Regel (bei keiner anderen Ausnahme) bzw. bleibt
    offen. Die Vollmacht braucht stets die Form (bei `nein` zu anderen Ausnahmen). -/
theorem beglaubigung_beispiele :
    beglaubigungErforderlich ⟨true, true, true, .offen⟩ = .nichtErforderlich ∧
    beglaubigungErforderlich ⟨false, true, true, .nein⟩ = .beglaubigt ∧
    beglaubigungErforderlich ⟨true, false, true, .nein⟩ = .beglaubigt ∧
    beglaubigungErforderlich ⟨true, true, false, .nein⟩ = .beglaubigt ∧
    beglaubigungErforderlich ⟨false, false, false, .offen⟩ = .offen ∧
    beglaubigungErforderlich ⟨false, false, false, .ja⟩ = .offen ∧
    vollmachtForm .nein = .beglaubigt ∧ vollmachtForm .offen = .offen := by decide

/-- Rechtsnachfolge: öffentliche Urkunden, soweit tunlich; sonst sagt der Text nicht, wie. -/
theorem rechtsnachfolge_beispiele :
    rechtsnachfolgeNachweis .ja = .oeffentlicheUrkunden ∧ rechtsnachfolgeNachweis .nein = .andererNachweisUngeregelt ∧
    rechtsnachfolgeNachweis .offen = .offen := by decide

/-- Eintragungspflicht der Zweigniederlassung ausländischer Rechtsträger: nur bei Ausland und inländischer Zweigniederlassung. -/
theorem eintragungspflicht_zweigniederlassung_grenzen :
    eintragungspflichtZweigniederlassung true true = true ∧ eintragungspflichtZweigniederlassung true false = false ∧
    eintragungspflichtZweigniederlassung false true = false := by decide

/-- Die Tätigkeit der Zweigniederlassung und das Personalstatut sind immer einzutragen (`RS0123719`: die Tätigkeit ist zwingend), das Register nur bei Vorsehen
    durch das Personalstatut, ein Vertreter nur, wenn seine Befugnis sich auf die Zweigniederlassung erstreckt. -/
theorem eintragungsangaben_zweigniederlassung :
    eintragungsangaben false = [.angabenNachFbg, .taetigkeit, .personalstatut] ∧
    eintragungsangaben true = [.angabenNachFbg, .taetigkeit, .personalstatut, .registerUndNummer] ∧
    vertreterEinzutragen false = .nein ∧ vertreterEinzutragen true = .offen := by decide

/-- Die Anmeldung ist nur vollständig, wenn der Nachweis und die Tatsachen da sind. -/
theorem anmeldung_vollstaendig_grenzen :
    anmeldungVollstaendig ⟨true, true⟩ = true ∧ anmeldungVollstaendig ⟨true, false⟩ = false ∧ anmeldungVollstaendig ⟨false, true⟩ = false := by decide

end AustrianLawLean.UGB.FirmenbuchFuehrung
