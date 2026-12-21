import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Rechtsmittel gegen das Urteil des Schöffengerichts und wer sie ergreifen kann (§§ 280, 282, 283 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 280 (`NOR40093269`), § 282 (`NOR40110150`), § 283 (`NOR40093273`).

Das Modul rechnet, **welche Rechtsmittel gegen das Urteil des Schöffengerichts offenstehen und an welches Gericht sie gehen** (§ 280), **wer die Nichtigkeitsbeschwerde ergreifen kann** zum Vorteil und zum Nachteil des Angeklagten (§ 282, mit dem Sonderfall des Privatbeteiligten) und **wogegen und von wem die Berufung ergriffen werden kann** (§ 283: Strafausspruch, Anrechnung, Feststellung nach § 260 Abs 2, privatrechtliche Ansprüche, Verweisung auf den Zivilrechtsweg). Brücken: das Gericht nach § 280 Satz 2 wird aus `Rechtsmittelgerichte.rechtsmittelgericht` gerechnet (§§ 33, 34), der Fall des § 282 Abs 2 (Privatbeteiligter) ist die Ausnahme in `Nichtigkeitsgruende.z234ZumNachteil` (§ 281 Abs 3 Satz 2), der Beispielsatz verbindet beide. Die Berufung wegen der Strafe (§ 283 Abs 2 Satz 1) wird aus § 282 gerechnet: berechtigt ist, wer zugunsten oder zum Nachteil des Angeklagten die Nichtigkeitsbeschwerde ergreifen kann (`personBerechtigtZumVorteil`, `personBerechtigtZumNachteil`), außer dem Privatbeteiligten; zwei Sätze (`berufungWegenStrafe_aus_282`, `privatbeteiligter_nur_im_fall_282_abs2`) belegen die Verbindung für alle Eingaben.

Zitate:
* **§ 280 StPO:**
  * § 280 Satz 1: „Gegen die Urteile der Landesgerichte als Schöffengerichte (§ 31 Abs. 3) stehen nur die Rechtsmittel der Nichtigkeitsbeschwerde und der Berufung offen.“
  * § 280 Satz 2: „Die Nichtigkeitsbeschwerde geht an den Obersten Gerichtshof, die Berufung an das Oberlandesgericht.“
* **§ 282 StPO:**
  * § 282 Abs 1 Satz 1: „Zugunsten des Angeklagten kann die Nichtigkeitsbeschwerde sowohl von ihm selbst als auch von seinem gesetzlichen Vertreter und von der Staatsanwaltschaft ergriffen werden.“
  * § 282 Abs 1 Satz 2: „Soweit es sich um die Beurteilung der geltend gemachten Nichtigkeitsgründe handelt, ist die zugunsten des Angeklagten von anderen ergriffene Nichtigkeitsbeschwerde als von ihm selbst eingelegt anzusehen.“
  * § 282 Abs 2 Satz 1: „Zum Nachteile des Angeklagten kann die Nichtigkeitsbeschwerde nur vom Staatsanwalt oder vom Privatankläger sowie vom Privatbeteiligten, jedoch von diesem nur im Fall eines Freispruchs und aus dem Grund des § 281 Abs. 1 Z 4 ergriffen werden.“
  * § 282 Abs 2 Satz 2: „Der Privatbeteiligte kann den zuvor angeführten Nichtigkeitsgrund überdies nur insoweit geltend machen, als er wegen des Freispruchs auf den Zivilrechtsweg verwiesen wurde und erkennbar ist, dass die Abweisung eines von ihm in der Hauptverhandlung gestellten Antrags einen auf die Geltendmachung seiner privatrechtlichen Ansprüche nachteiligen Einfluss zu üben vermochte.“
* **§ 283 StPO:**
  * § 283 Abs 1: „Die Berufung kann nur gegen den Ausspruch über die Strafe und gegen den Ausspruch über die privatrechtlichen Ansprüche ergriffen werden.“
  * § 283 Abs 2 Satz 1: „Wegen des Ausspruches über die Strafe kann die Berufung von allen zur Ergreifung der Nichtigkeitsbeschwerde Berechtigten mit Ausnahme des Privatbeteiligten ergriffen werden.“
  * § 283 Abs 2 Satz 2: „Eine unterbliebene oder fehlerhafte Anrechnung einer Vorhaft oder einer im Ausland verbüßten Strafe kann mit Berufung nur dann geltend gemacht werden, wenn die Berufung zugleich aus anderen Gründen ergriffen wird.“
  * § 283 Abs 3: „Die im § 260 Abs. 2 erwähnte Feststellung kann zugunsten und zum Nachteil des Angeklagten mit Berufung angefochten werden.“
  * § 283 Abs 4 Satz 1: „Gegen die Entscheidung über die privatrechtlichen Ansprüche können nur der Angeklagte und dessen gesetzliche Vertreter und Erben Berufung einlegen.“
  * § 283 Abs 4 Satz 2: „Gegen die Verweisung auf den Zivilrechtsweg können nach Maßgabe des § 366 Abs. 3 der Privatbeteiligte und seine Erben Berufung einlegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 280: 47 Treffer, § 282: 115 Treffer, § 283: 110 Treffer; je 10 gelesen, **die übrigen nicht abgefragt**). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0099067** (`ECLI:AT:OGH0002:1971:RS0099067`): »Fälschlich als Berufung bezeichnete Rechtsmittel werden zwar nach der Übung des OGH als Nichtigkeitsbeschwerde behandelt, wenn die falsche Bezeichnung offenkundig auf einem Irrtum (einem "Vergreifen" im Sinne des § 467 Abs 2 StPO) beruht (EvBl 1946/512, EvBl 1961/376) oder eine in den Rahmen einer ausgeführten Nichtigkeitsbeschwerde gehörige Rüge sich unter den Ausführungen zur Berufung befindet (SSt 31/71 und SSt 10/16).« Gerechnet in `alsNichtigkeitsbeschwerdeBehandelt` (offenkundiges Vergreifen oder eine Nichtigkeitsrüge unter den Berufungsausführungen: als Nichtigkeitsbeschwerde behandelt, ausdrücklicher Berufungswille der Staatsanwaltschaft: nicht).
* **OGH RS0099013** (`ECLI:AT:OGH0002:1995:RS0099013`): »Wenngleich ein Vergreifen in der Bezeichnung des Rechtsmittels nicht schadet, kann in der Anmeldung einer Berufung die Anmeldung einer Nichtigkeitsbeschwerde nicht erblickt werden, wenn darin nicht - auch nur ansatzweise - vorgebracht wird, dass Nichtigkeitsgründe vorlägen.« Gerechnet in `anmeldungAlsNichtigkeitsbeschwerde` (die Anmeldung einer Berufung ist keine Anmeldung der Nichtigkeitsbeschwerde, wenn nicht auch nur ansatzweise Nichtigkeitsgründe vorgebracht werden).
* **OGH RS0098904** (`ECLI:AT:OGH0002:1960:RS0098904`): »Eine gegen ein Schöffengerichtsurteil erhobene und als solche bezeichnete Schuldberufung ist vom OGH als unzulässig zurückzuweisen.« Gerechnet in `berufungsausspruch` (die als solche bezeichnete Schuldberufung gegen ein Schöffengerichtsurteil ist unzulässig: `ausgeschlossen`).
* **OGH RS0099894** (`ECLI:AT:OGH0002:1976:RS0099894`): »Eine gegen den Ausspruch über die Schuld ausgeführte Berufung wird (arg e contr § 283 Abs 1 StPO) gemäß §§ 294 Abs 4, 296 Abs 2 StPO bereits in nicht öffentlicher Sitzung zurückgewiesen.« Gerechnet in `berufungsausspruch` (die gegen den Ausspruch über die Schuld ausgeführte Berufung ist nach dem Umkehrschluss aus § 283 Abs 1 unzulässig).
* **OGH RS0098959** (`ECLI:AT:OGH0002:1984:RS0098959`): »Die Entscheidung über privatrechtliche Ansprüche kann nur mit Berufung, nicht aber mit Nichtigkeitsbeschwerde angefochten werden.« Gerechnet in `nichtigkeitsbeschwerdeGegenAusspruch` (die Entscheidung über privatrechtliche Ansprüche kann nur mit Berufung angefochten werden).
* **OGH RS0098338** (`ECLI:AT:OGH0002:1995:RS0098338`): »Gegen eine Freispruch ist von den Prozeßgesetzen eine Berufung nicht eingeräumt. Eine dennoch erhobene - mit der Nichtigkeitsbeschwerde verbundene - Berufung der Staatsanwaltschaft gegen ein freisprechendes Erkenntnis ist darum zurückzuweisen.« Gerechnet in `berufungsausspruch` (gegen einen Freispruch ist eine Berufung nicht eingeräumt; die mit der Nichtigkeitsbeschwerde verbundene Berufung der Staatsanwaltschaft ist zurückzuweisen).
* **OGH RS0099034** (`ECLI:AT:OGH0002:1974:RS0099034`): »Bekämpft die Staatsanwaltschaft einen Qualifikationsfreispruch lediglich wegen seiner formellrechtlichen Verfehltheit (von zwei angeklagten idealkonkurrierenden Straftaten erfolgte wegen einer ein Schuldspruch, von der zweiten hingegen ein Freispruch, obwohl die Nichtannahme des anderen Tatbestandes nur in den Gründen zu erörtern gewesen wäre), so fehlt es an einem rechtlichen Interesse zur Bekämpfung dieses Freispruches und damit an der Rechtsmittellegitimation (RZ 1961,57).« Gerechnet in `staatsanwaltschaftInteresse` (kein rechtliches Interesse, wenn nur die formellrechtliche Verfehltheit eines Qualifikationsfreispruchs bekämpft wird).
* **OGH RS0098988** (`ECLI:AT:OGH0002:1974:RS0098988`): »Jedes Rechtsmittel setzt voraus, daß Rechte des Rechtsmittelwerbers durch die angefochtene Entscheidung beeinträchtigt wurden, wogegen er durch das Rechtsmittel Abhilfe sucht.« Gerechnet in `beschwerVoraussetzung` (jedes Rechtsmittel setzt eine Beeinträchtigung von Rechten des Rechtsmittelwerbers voraus), ebenso RS0099046 (rechtliches Interesse).
* **OGH RS0134775** (`ECLI:AT:OGH0002:2024:RS0134775`): »Urteilsanfechtung mit Nichtigkeitsbeschwerde zum Vorteil des Angeklagten gegen dessen Willen ist der Staatsanwaltschaft im kollegialgerichtlichen Verfahren verwehrt.« Gerechnet in `zumVorteilBerechtigt` (die Staatsanwaltschaft kann im kollegialgerichtlichen Verfahren die Nichtigkeitsbeschwerde nicht gegen den Willen des Angeklagten zu dessen Vorteil ergreifen).
* **OGH RS0126727** (`ECLI:AT:OGH0002:2011:RS0126727`): »Stellt der Betroffene seine Zurechnungsunfähigkeit im Tatzeitpunkt in Frage, führt er die Nichtigkeitsbeschwerde unzulässig zu seinem Nachteil aus.« Gerechnet in `betroffenerFuehrtZumNachteilAus` (wer seine Zurechnungsunfähigkeit im Tatzeitpunkt in Frage stellt, führt die Nichtigkeitsbeschwerde unzulässig zu seinem Nachteil aus).
* **OGH RS0130946** (`ECLI:AT:OGH0002:2016:RS0130946`): »Mit der dem Privatbeteiligten eingeräumten Nichtigkeitsbeschwerde kann ausschließlich die Abweisung eines Beweisantrags (§ 55 StPO), nicht aber sonstige Anträge geltend gemacht werden.« Gerechnet in `privatbeteiligtenAntragGeruegt` (der Privatbeteiligte kann nur die Abweisung eines Beweisantrags rügen).
* **OGH RS0099945** (`ECLI:AT:OGH0002:1954:RS0099945`): »Ein rechtswirksam abgegebener Rechtsmittelverzicht ist stets unwiderruflich (vgl KH 1295, 2902, SSt VIII/6 ua).« Gerechnet in `verzichtWiderruflich` (ein rechtswirksam abgegebener Rechtsmittelverzicht ist stets unwiderruflich).

Gelesen und nicht übernommen: RS0106264 (die Frage, welchen rechtserheblichen Inhalt eine Entscheidung hat, ist eine Rechtsfrage: Auslegungsgrundsatz ohne Bedingung), RS0126347 (Gegenstand der Anfechtung ist die urschriftliche Ausfertigung des verkündeten Urteils: Verfahrensfrage), RS0097073 (Tod des Angeklagten im Rechtsmittelstadium: Wirkung auf die Strafverfolgung, nicht auf die Zulässigkeit nach §§ 280 bis 283), RS0117070 (keine Verknüpfung der Rechtsmittellegitimation mit vorher abgegebenen Parteienäußerungen: Negativaussage ohne Bedingung), RS0127315, RS0134391 (Begründungs- und Bestimmtheitsfragen der Rüge), RS0130834 (Zurückweisungsgrund nach § 285a Z 1 bei der Subsidiaranklägerin als Privatbeteiligter: gerechnet im Modul `AusfuehrungNichtigkeitsbeschwerde`), RS0086743 (Finanzstrafbehörde, andere Rechtsgrundlage: FinStrG, nicht § 282 StPO), RS0122140, RS0088035, RS0099865, RS0090341, RS0113980 und RS0135337 (Sanktionsrüge und Berufung wegen des Strafausspruchs: gerechnet im Modul `Nichtigkeitsgruende` oder Strafzumessung im Einzelfall), RS0109969 und RS0135485 (Berufungsgericht und Berufungsgrundlage: Modul `BerufungOberlandesgericht`).

## Spannungen

* **Keine Spannung zwischen Gesetz und Rechtsprechung gefunden** beim Gericht (§ 280 Satz 2). RS0134775 beschränkt die Befugnis der Staatsanwaltschaft aus § 282 Abs 1 Satz 1 im kollegialgerichtlichen Verfahren (Zustimmung des Angeklagten zum Vorteil); das ist eine Einschränkung des Wortlauts durch den Obersten Gerichtshof und als Rechtssatz in `zumVorteilBerechtigt` gerechnet (die Staatsanwaltschaft kann gegen den Willen des Angeklagten nicht, bei dessen Zustimmung oder fehlendem Widerspruch ja).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zugunsten des Angeklagten‘ (§ 282 Abs 1 Satz 1):** Der Satz zählt auf, wer die Beschwerde ergreifen kann („sowohl … als auch …“) und enthält kein ‚nur‘; das Modell macht daraus für die Aufgezählten die Befugnis (`besteht`) und für Nichtgenannte nichts (`nichtGeregelt`), nicht den Ausschluss.
* **‚Nach Maßgabe des § 366 Abs 3‘ (§ 283 Abs 4 Satz 2):** Welche Voraussetzungen § 366 Abs 3 hat, rechnet das Modul nicht; die Voraussetzungen sind eine Wertung und Eingabe.
* **‚Erkennbar ist, dass die Abweisung … nachteiligen Einfluss … zu üben vermochte‘ (§ 282 Abs 2 Satz 2):** Wertung und Eingabe.

## Befunde

* **Berufung gegen die Schuld ist ausgeschlossen (`berufungsausspruch`):** Die Berufung gegen das Urteil des Schöffengerichts kann nicht den Schuldspruch angreifen; die Feststellung nach § 260 Abs 2 ist nach Abs 3 ausdrücklich ausgenommen (anfechtbar).
* **Der Privatbeteiligte hat eng begrenzte Rechte (`zumNachteilBerechtigt`, `berufungWegenStrafe`):** Zum Nachteil des Angeklagten nur bei Freispruch aus Z 4 und Verweisung auf den Zivilrechtsweg; keine Berufung wegen der Strafe (`ausgeschlossen`).
* **Das Gericht folgt dem Rechtsmittel (`gerichtNach280`):** Die Nichtigkeitsbeschwerde geht an den Obersten Gerichtshof, die Berufung an das Oberlandesgericht; beide Antworten sind aus `Rechtsmittelgerichte.rechtsmittelgericht` gerechnet.

**Annahmen:** Die Wertungen (Interesse, Einfluss, Voraussetzungen nach § 366 Abs 3) und die Tatsachen (Beschwerdeführer, Urteilsart, Wille des Angeklagten) sind Eingaben. Das Verfahren ist das Verfahren vor dem Schöffengericht; für andere Gerichte sagt § 280 nichts.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 68 Mutanten, 63 gültig, 62 getötet, 1 überlebt, 5 ungültig. Der Überlebende vertauscht nur Operanden von `Wertung.und` in `zumNachteilBerechtigt` (kommutativ); er ist gleichwertig. Definitionen ohne gültigen Mutanten: `rechtsmittelOffen`, `beschwerVoraussetzung`, `privatbeteiligtenAntragGeruegt`, `berufungsausspruch`, `nichtigkeitsbeschwerdeGegenAusspruch`, `berufungGegenPrivatrechtlicheAnsprueche`, `berufungGegenVerweisung`.

## Nicht modelliert

* Die Wirkung des Todes des Angeklagten im Rechtsmittelstadium und die Fristen der Rechtsmittel (Anmeldung, Ausführung) stehen nicht in §§ 280 bis 283; die Fristen sind im Modul `AusfuehrungNichtigkeitsbeschwerde` gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 280, 282, 283 StPO, OGH RS0099067, RS0099013, RS0098904, RS0099894, RS0098959, RS0098338, RS0099034, RS0098988, RS0134775, RS0126727, RS0130946, RS0099945 | `paragraph280_beispiele`, `nichtigkeitsbeschwerde_282_beispiele`, `berufung_283_beispiele`, `berufungWegenStrafe_aus_282`, `privatbeteiligter_nur_im_fall_282_abs2`

namespace AustrianLawLean.StPO.RechtsmittelBerechtigte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (Urteilsart)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 280: Rechtsmittel gegen das Urteil -/

/-- Die Form eines Rechtsmittels gegen das Urteil des Schöffengerichts. -/
inductive Rechtsmittelform where
  /-- Die Nichtigkeitsbeschwerde. -/
  | nichtigkeitsbeschwerde
  /-- Die Berufung. -/
  | berufung
  /-- Ein anderes Rechtsmittel (zum Beispiel Beschwerde oder Einspruch). -/
  | anderes
  deriving DecidableEq, Repr

/-- § 280 Satz 1: Gegen die Urteile der Landesgerichte als Schöffengerichte stehen nur die Rechtsmittel der Nichtigkeitsbeschwerde und der Berufung offen: beide bestehen (`besteht`), jedes andere Rechtsmittel gegen ein solches Urteil ist `ausgeschlossen`. Für Urteile anderer Gerichte sagt § 280 nichts (`nichtGeregelt`).
    * @key p280/t1/satz1 -/
def rechtsmittelOffen (g : Hauptverfahrensgericht) (f : Rechtsmittelform) : Ausgang :=
  match g, f with
  | .schoeffengericht, .nichtigkeitsbeschwerde | .schoeffengericht, .berufung => .besteht
  | .schoeffengericht, .anderes => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- § 280 Satz 2 (Brücke zu `Rechtsmittelgerichte.rechtsmittelgericht`, §§ 33, 34): Die Nichtigkeitsbeschwerde geht an den Obersten Gerichtshof, die Berufung an das Oberlandesgericht; bei einem anderen Rechtsmittel gibt es nach § 280 kein Gericht (`none`). Das Ergebnis ist aus der Zuständigkeitsregel des Moduls `Rechtsmittelgerichte` gerechnet, nicht als Konstante gesetzt.
    * @key p280/t1/satz2 -/
def gerichtNach280 (f : Rechtsmittelform) : Option Gerichtsstufe :=
  match f with
  | .nichtigkeitsbeschwerde => some (AustrianLawLean.StPO.Rechtsmittelgerichte.rechtsmittelgericht .schoeffengericht .nichtigkeitsbeschwerde)
  | .berufung => some (AustrianLawLean.StPO.Rechtsmittelgerichte.rechtsmittelgericht .schoeffengericht .berufung)
  | .anderes => none

/-- Rechtsprechung (RS0099067) zu § 280: Ein fälschlich als Berufung bezeichnetes Rechtsmittel wird als Nichtigkeitsbeschwerde behandelt, wenn die falsche Bezeichnung offenkundig auf einem Irrtum (Vergreifen) beruht oder eine in den Rahmen einer ausgeführten Nichtigkeitsbeschwerde gehörige Rüge sich unter den Berufungsausführungen befindet (hinreichende Bedingung, `besteht`); hat die Staatsanwaltschaft ausdrücklich nur die Berufungsausführung gewollt, ist die Umdeutung `ausgeschlossen`. Ein nicht als Berufung bezeichnetes Rechtsmittel betrifft der Rechtssatz nicht (`nichtGeregelt`).
    * Rechtsprechung zu § 280. -/
def alsNichtigkeitsbeschwerdeBehandelt (bezeichnetAlsBerufung ausdruecklicherBerufungswille : Bool)
    (vergreifenOffenkundig nichtigkeitsrugeUnterBerufungsausfuehrungen : Wertung) : Ausgang :=
  if !bezeichnetAlsBerufung then .nichtGeregelt
  else if ausdruecklicherBerufungswille then .ausgeschlossen
  else vonWertungHinreichend (Wertung.oder vergreifenOffenkundig nichtigkeitsrugeUnterBerufungsausfuehrungen)

/-- Rechtsprechung (RS0099013) zu § 280: In der Anmeldung einer Berufung kann die Anmeldung einer Nichtigkeitsbeschwerde nicht erblickt werden, wenn darin nicht, auch nur ansatzweise, Nichtigkeitsgründe vorgebracht werden (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 280. -/
def anmeldungAlsNichtigkeitsbeschwerde (bezeichnetAlsBerufung nichtigkeitsgruendeAnsatzweiseVorgebracht : Bool) : Ausgang :=
  if bezeichnetAlsBerufung && !nichtigkeitsgruendeAnsatzweiseVorgebracht then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0098988): Jedes Rechtsmittel setzt voraus, dass Rechte des Rechtsmittelwerbers durch die angefochtene Entscheidung beeinträchtigt wurden (und ein rechtliches Interesse, RS0099046): ohne Beeinträchtigung `ausgeschlossen`, mit Beeinträchtigung erfüllt die notwendige Bedingung (`nichtGeregelt`), `offen` bleibt `offen`.
    * Rechtsprechung zu § 280. -/
def beschwerVoraussetzung (rechteDesRechtsmittelwerbersBeeintraechtigt : Wertung) : Ausgang :=
  vonWertungNotwendig rechteDesRechtsmittelwerbersBeeintraechtigt

/-- Rechtsprechung (RS0099034): Bekämpft die Staatsanwaltschaft einen Qualifikationsfreispruch lediglich wegen seiner formellrechtlichen Verfehltheit, fehlt das rechtliche Interesse (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 280. -/
def staatsanwaltschaftInteresse (bekaempftNurFormellrechtlicheVerfehltheitEinesQualifikationsfreispruchs : Bool) : Ausgang :=
  if bekaempftNurFormellrechtlicheVerfehltheitEinesQualifikationsfreispruchs then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0099945): Ein rechtswirksam abgegebener Rechtsmittelverzicht ist stets unwiderruflich: der Widerruf ist `ausgeschlossen`; war er nicht rechtswirksam, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 282. -/
def verzichtWiderruflich (verzichtRechtswirksamAbgegeben : Bool) : Ausgang :=
  if verzichtRechtswirksamAbgegeben then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 280: Nur beide Rechtsmittel stehen beim Schöffengericht offen, die Gerichte folgen aus §§ 33 und 34; die Umdeutung und die Anmeldung richten sich nach dem Vergreifen, den Ausführungen und dem Willen; ohne Beschwer kein Rechtsmittel. -/
theorem paragraph280_beispiele :
    rechtsmittelOffen .schoeffengericht .nichtigkeitsbeschwerde = .besteht ∧ rechtsmittelOffen .schoeffengericht .berufung = .besteht ∧
    rechtsmittelOffen .schoeffengericht .anderes = .ausgeschlossen ∧ rechtsmittelOffen .bezirksgericht .anderes = .nichtGeregelt ∧
    gerichtNach280 .nichtigkeitsbeschwerde = some .obersterGerichtshof ∧ gerichtNach280 .berufung = some .oberlandesgericht ∧ gerichtNach280 .anderes = none ∧
    alsNichtigkeitsbeschwerdeBehandelt true false .ja .nein = .besteht ∧ alsNichtigkeitsbeschwerdeBehandelt true false .nein .ja = .besteht ∧
    alsNichtigkeitsbeschwerdeBehandelt true false .nein .nein = .nichtGeregelt ∧ alsNichtigkeitsbeschwerdeBehandelt true true .ja .ja = .ausgeschlossen ∧
    alsNichtigkeitsbeschwerdeBehandelt false false .ja .ja = .nichtGeregelt ∧ alsNichtigkeitsbeschwerdeBehandelt true false .offen .nein = .offen ∧
    anmeldungAlsNichtigkeitsbeschwerde true false = .ausgeschlossen ∧ anmeldungAlsNichtigkeitsbeschwerde true true = .nichtGeregelt ∧
    anmeldungAlsNichtigkeitsbeschwerde false false = .nichtGeregelt ∧
    beschwerVoraussetzung .nein = .ausgeschlossen ∧ beschwerVoraussetzung .ja = .nichtGeregelt ∧ beschwerVoraussetzung .offen = .offen ∧
    staatsanwaltschaftInteresse true = .ausgeschlossen ∧ staatsanwaltschaftInteresse false = .nichtGeregelt ∧
    verzichtWiderruflich true = .ausgeschlossen ∧ verzichtWiderruflich false = .nichtGeregelt := by
  decide

/-! ## § 282: Wer die Nichtigkeitsbeschwerde ergreifen kann -/

/-- Wer ein Rechtsmittel gegen das Urteil ergreift. -/
inductive Rechtsmittelwerber where
  /-- Der Angeklagte. -/
  | angeklagter
  /-- Der gesetzliche Vertreter des Angeklagten. -/
  | gesetzlicherVertreterDesAngeklagten
  /-- Die Erben des Angeklagten. -/
  | erbenDesAngeklagten
  /-- Die Staatsanwaltschaft. -/
  | staatsanwaltschaft
  /-- Der Privatankläger. -/
  | privatanklaeger
  /-- Der Privatbeteiligte. -/
  | privatbeteiligter
  /-- Die Erben des Privatbeteiligten. -/
  | erbenDesPrivatbeteiligten
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Personen, die nach § 282 Abs 1 Satz 1 die Nichtigkeitsbeschwerde zugunsten des Angeklagten ergreifen können: der Angeklagte, sein gesetzlicher Vertreter und die Staatsanwaltschaft. -/
def personBerechtigtZumVorteil (b : Rechtsmittelwerber) : Bool :=
  b == .angeklagter || b == .gesetzlicherVertreterDesAngeklagten || b == .staatsanwaltschaft

/-- Die Personen, die nach § 282 Abs 2 Satz 1 die Nichtigkeitsbeschwerde zum Nachteil des Angeklagten ergreifen können: die Staatsanwaltschaft, der Privatankläger und (eingeschränkt) der Privatbeteiligte. -/
def personBerechtigtZumNachteil (b : Rechtsmittelwerber) : Bool :=
  b == .staatsanwaltschaft || b == .privatanklaeger || b == .privatbeteiligter

/-- § 282 Abs 1 Satz 1 (mit RS0134775): Zugunsten des Angeklagten kann die Nichtigkeitsbeschwerde sowohl von ihm selbst als auch von seinem gesetzlichen Vertreter und von der Staatsanwaltschaft ergriffen werden: Die Genannten haben die Befugnis (`besteht`), andere Personen nicht ausdrücklich (`nichtGeregelt`, kein ‚nur‘ im Text). Die Staatsanwaltschaft kann im kollegialgerichtlichen Verfahren die Beschwerde nicht gegen den Willen des Angeklagten zu dessen Vorteil ergreifen (`ausgeschlossen`); bei offenem Willen bleibt es `offen`.
    * @key p282/abs1/satz1 -/
def zumVorteilBerechtigt (b : Rechtsmittelwerber) (kollegialgerichtlichesVerfahren : Bool) (gegenDenWillenDesAngeklagten : Wertung) : Ausgang :=
  if !personBerechtigtZumVorteil b then .nichtGeregelt
  else if b == .staatsanwaltschaft && kollegialgerichtlichesVerfahren then
    (match gegenDenWillenDesAngeklagten with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen)
  else .besteht

/-- § 282 Abs 1 Satz 2: Soweit es sich um die Beurteilung der geltend gemachten Nichtigkeitsgründe handelt, ist die zugunsten des Angeklagten von anderen ergriffene Nichtigkeitsbeschwerde als von ihm selbst eingelegt anzusehen: Die Fiktion `besteht` für jeden anderen Beschwerdeführer, der zugunsten des Angeklagten Beschwerde ergreift; beim Angeklagten selbst und bei einer Beschwerde zum Nachteil ist sie nicht anwendbar (`nichtGeregelt`).
    * @key p282/abs1/satz2 -/
def giltAlsVomAngeklagtenEingelegt (b : Rechtsmittelwerber) (zugunstenDesAngeklagten : Bool) : Ausgang :=
  if zugunstenDesAngeklagten && b != .angeklagter then .besteht else .nichtGeregelt

/-- Der Antrag, dessen Abweisung der Privatbeteiligte rügt. -/
inductive Antragsgegenstand where
  /-- Ein Beweisantrag (§ 55). -/
  | beweisantrag
  /-- Ein sonstiger Antrag. -/
  | sonstigerAntrag
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0130946) zu § 282 Abs 2: Mit der dem Privatbeteiligten eingeräumten Nichtigkeitsbeschwerde kann ausschließlich die Abweisung eines Beweisantrags, nicht aber ein sonstiger Antrag geltend gemacht werden (`ausgeschlossen`); beim Beweisantrag sagt der Rechtssatz nichts weiter (`nichtGeregelt`).
    * Rechtsprechung zu § 282. -/
def privatbeteiligtenAntragGeruegt (a : Antragsgegenstand) : Ausgang :=
  match a with
  | .beweisantrag => .nichtGeregelt
  | .sonstigerAntrag => .ausgeschlossen

/-- Der in § 282 Abs 2 geregelte Fall, den § 281 Abs 3 Satz 2 ausnimmt: Beschwerde des Privatbeteiligten gegen einen Freispruch aus Z 4 (Eingabe der Ausnahme in `Nichtigkeitsgruende.z234ZumNachteil`; die Zeile in `zumNachteilBerechtigt` für den Privatbeteiligten folgt aus derselben Definition). -/
def istFallDes282Abs2 (b : Rechtsmittelwerber) (u : Urteilsart) (g : Nichtigkeitsgrund) : Bool :=
  b == .privatbeteiligter && u == .freispruch && g == .z4

/-- § 282 Abs 2 Satz 1 und 2: Zum Nachteil des Angeklagten kann die Nichtigkeitsbeschwerde nur vom Staatsanwalt oder vom Privatankläger sowie vom Privatbeteiligten ergriffen werden, von diesem nur im Fall eines Freispruchs und aus dem Grund des § 281 Abs 1 Z 4 und nur, soweit er wegen des Freispruchs auf den Zivilrechtsweg verwiesen wurde und erkennbar ist, dass die Abweisung eines von ihm gestellten Antrags einen nachteiligen Einfluss auf seine privatrechtlichen Ansprüche zu üben vermochte. Staatsanwaltschaft und Privatankläger haben die Befugnis (`besteht`), der Privatbeteiligte nur bei Freispruch, Z 4, Verweisung und erkennbarem Einfluss (alle erfüllt: `besteht`, eine verneint: `ausgeschlossen`, sonst `offen`); alle anderen sind `ausgeschlossen` („nur“). Die Erben des Privatbeteiligten sind vom Text nicht genannt (`ausgeschlossen`).
    * @key p282/abs2/satz1, p282/abs2/satz2 -/
def zumNachteilBerechtigt (b : Rechtsmittelwerber) (u : Urteilsart) (g : Nichtigkeitsgrund) (aufZivilrechtswegVerwiesen einflussErkennbar : Wertung) : Ausgang :=
  if !personBerechtigtZumNachteil b then .ausgeschlossen
  else if b == .privatbeteiligter then
    vonWertungAusloesend (Wertung.und (Wertung.ofBool (istFallDes282Abs2 b u g)) (Wertung.und aufZivilrechtswegVerwiesen einflussErkennbar))
  else .besteht

/-- Rechtsprechung (RS0126727) zu § 282: Stellt der Betroffene seine Zurechnungsunfähigkeit im Tatzeitpunkt in Frage, führt er die Nichtigkeitsbeschwerde unzulässig zu seinem Nachteil aus (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 282. -/
def betroffenerFuehrtZumNachteilAus (stelltZurechnungsunfaehigkeitInFrage : Bool) : Ausgang :=
  if stelltZurechnungsunfaehigkeitInFrage then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 282: Zum Vorteil: Angeklagter, Vertreter und Staatsanwaltschaft (diese nicht gegen den Willen im Kollegialgericht), andere nicht geregelt; Fiktion; zum Nachteil: Staatsanwaltschaft und Privatankläger ja, der Privatbeteiligte nur im Sonderfall, der Angeklagte nie; der Sonderfall ist die Ausnahme in § 281 Abs 3 Satz 2. -/
theorem nichtigkeitsbeschwerde_282_beispiele :
    zumVorteilBerechtigt .angeklagter true .ja = .besteht ∧ zumVorteilBerechtigt .gesetzlicherVertreterDesAngeklagten true .ja = .besteht ∧
    zumVorteilBerechtigt .staatsanwaltschaft true .nein = .besteht ∧ zumVorteilBerechtigt .staatsanwaltschaft true .ja = .ausgeschlossen ∧
    zumVorteilBerechtigt .staatsanwaltschaft true .offen = .offen ∧ zumVorteilBerechtigt .staatsanwaltschaft false .ja = .besteht ∧
    zumVorteilBerechtigt .privatbeteiligter true .nein = .nichtGeregelt ∧ zumVorteilBerechtigt .andere false .nein = .nichtGeregelt ∧
    giltAlsVomAngeklagtenEingelegt .staatsanwaltschaft true = .besteht ∧ giltAlsVomAngeklagtenEingelegt .angeklagter true = .nichtGeregelt ∧
    giltAlsVomAngeklagtenEingelegt .staatsanwaltschaft false = .nichtGeregelt ∧
    privatbeteiligtenAntragGeruegt .beweisantrag = .nichtGeregelt ∧ privatbeteiligtenAntragGeruegt .sonstigerAntrag = .ausgeschlossen ∧
    zumNachteilBerechtigt .staatsanwaltschaft .schuldspruch .z1 .nein .nein = .besteht ∧ zumNachteilBerechtigt .privatanklaeger .freispruch .z4 .nein .nein = .besteht ∧
    zumNachteilBerechtigt .privatbeteiligter .freispruch .z4 .ja .ja = .besteht ∧ zumNachteilBerechtigt .privatbeteiligter .freispruch .z4 .nein .ja = .ausgeschlossen ∧
    zumNachteilBerechtigt .privatbeteiligter .freispruch .z4 .ja .offen = .offen ∧ zumNachteilBerechtigt .privatbeteiligter .schuldspruch .z4 .ja .ja = .ausgeschlossen ∧
    zumNachteilBerechtigt .privatbeteiligter .freispruch .z2 .ja .ja = .ausgeschlossen ∧ zumNachteilBerechtigt .angeklagter .freispruch .z4 .ja .ja = .ausgeschlossen ∧
    zumNachteilBerechtigt .erbenDesPrivatbeteiligten .freispruch .z4 .ja .ja = .ausgeschlossen ∧
    istFallDes282Abs2 .privatbeteiligter .freispruch .z4 = true ∧ istFallDes282Abs2 .staatsanwaltschaft .freispruch .z4 = false ∧
    istFallDes282Abs2 .privatbeteiligter .schuldspruch .z4 = false ∧ istFallDes282Abs2 .privatbeteiligter .freispruch .z2 = false ∧
    AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumNachteil .z4 .zumNachteil (istFallDes282Abs2 .privatbeteiligter .freispruch .z4) .nein .nein .nein .nein = .nichtGeregelt ∧
    AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumNachteil .z4 .zumNachteil (istFallDes282Abs2 .staatsanwaltschaft .freispruch .z4) .nein .nein .nein .nein = .ausgeschlossen ∧
    betroffenerFuehrtZumNachteilAus true = .ausgeschlossen ∧ betroffenerFuehrtZumNachteilAus false = .nichtGeregelt := by
  decide

/-! ## § 283: Berufung -/

/-- Der Ausspruch des Urteils, gegen den die Berufung gerichtet wird. -/
inductive Urteilsausspruch where
  /-- Der Ausspruch über die Schuld. -/
  | schuld
  /-- Der Ausspruch über die Strafe. -/
  | strafe
  /-- Die Feststellung nach § 260 Abs 2 (Einziehung, Verfall oder Ähnliches). -/
  | feststellungParagraph260Abs2
  /-- Der Ausspruch über die privatrechtlichen Ansprüche. -/
  | privatrechtlicheAnsprueche
  /-- Ein sonstiger Ausspruch. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 283 Abs 1 und 3 (mit RS0098904, RS0099894 und RS0098338): Die Berufung kann nur gegen den Ausspruch über die Strafe und gegen den Ausspruch über die privatrechtlichen Ansprüche ergriffen werden; die Feststellung nach § 260 Abs 2 kann nach Abs 3 zugunsten und zum Nachteil des Angeklagten angefochten werden. Diese drei sind `besteht`; gegen die Schuld und gegen jeden sonstigen Ausspruch ist die Berufung `ausgeschlossen` („nur“). Gegen einen Freispruch ist eine Berufung wegen der Strafe nicht eingeräumt (`ausgeschlossen`, RS0098338).
    * @key p283/abs1, p283/abs3 -/
def berufungsausspruch (a : Urteilsausspruch) (u : Urteilsart) : Ausgang :=
  match a, u with
  | .strafe, .freispruch => .ausgeschlossen
  | .strafe, _ | .privatrechtlicheAnsprueche, _ | .feststellungParagraph260Abs2, _ => .besteht
  | .schuld, _ | .sonstiger, _ => .ausgeschlossen

/-- Rechtsprechung (RS0098959) zu § 283: Die Entscheidung über privatrechtliche Ansprüche kann nur mit Berufung, nicht mit Nichtigkeitsbeschwerde angefochten werden (`ausgeschlossen`); jeder andere Ausspruch ist von dem Rechtssatz nicht betroffen (`nichtGeregelt`).
    * Rechtsprechung zu § 283. -/
def nichtigkeitsbeschwerdeGegenAusspruch (a : Urteilsausspruch) : Ausgang :=
  match a with
  | .privatrechtlicheAnsprueche => .ausgeschlossen
  | _ => .nichtGeregelt

/-- § 283 Abs 2 Satz 1: Wegen des Ausspruches über die Strafe kann die Berufung von allen zur Ergreifung der Nichtigkeitsbeschwerde Berechtigten mit Ausnahme des Privatbeteiligten ergriffen werden. Gerechnet aus § 282: Berechtigt ist, wer zugunsten (`personBerechtigtZumVorteil`: Angeklagter, gesetzlicher Vertreter, Staatsanwaltschaft) oder zum Nachteil (`personBerechtigtZumNachteil`: Staatsanwaltschaft, Privatankläger, Privatbeteiligter) die Nichtigkeitsbeschwerde ergreifen kann; der Privatbeteiligte ist ausdrücklich ausgenommen (`ausgeschlossen`). Wer nach § 282 nicht berechtigt ist, den Satz sagt nichts (`nichtGeregelt`); die Erben des Angeklagten nennt § 282 nicht.
    * @key p283/abs2/satz1 -/
def berufungWegenStrafe (b : Rechtsmittelwerber) : Ausgang :=
  if b == .privatbeteiligter then .ausgeschlossen
  else if personBerechtigtZumVorteil b || personBerechtigtZumNachteil b then .besteht
  else .nichtGeregelt

/-- Brücke zwischen § 283 Abs 2 Satz 1 und § 282 (für alle Rechtsmittelwerber): Wer wegen der Strafe berufen kann, ist nicht der Privatbeteiligte und ist zugunsten oder zum Nachteil des Angeklagten zur Nichtigkeitsbeschwerde berechtigt (in der Rechnung der Funktionen `zumVorteilBerechtigt` oder `zumNachteilBerechtigt`). -/
theorem berufungWegenStrafe_aus_282 (b : Rechtsmittelwerber) (h : berufungWegenStrafe b = .besteht) :
    b ≠ .privatbeteiligter ∧
      (zumVorteilBerechtigt b false .nein = .besteht ∨ zumNachteilBerechtigt b .schuldspruch .z1 .nein .nein = .besteht) := by
  revert h
  cases b <;> decide

/-- Die Ausnahme des § 281 Abs 3 Satz 2 und das Recht des Privatbeteiligten nach § 282 Abs 2 stimmen überein: Beschwerde des Privatbeteiligten zum Nachteil ist nur im Fall des § 282 Abs 2 möglich (`besteht` nur, wenn `istFallDes282Abs2` gilt). -/
theorem privatbeteiligter_nur_im_fall_282_abs2 (u : Urteilsart) (g : Nichtigkeitsgrund) (a e : Wertung)
    (h : zumNachteilBerechtigt .privatbeteiligter u g a e = .besteht) : istFallDes282Abs2 .privatbeteiligter u g = true := by
  revert h
  cases u <;> cases g <;> cases a <;> cases e <;> decide

/-- § 283 Abs 2 Satz 2: Eine unterbliebene oder fehlerhafte Anrechnung einer Vorhaft oder einer im Ausland verbüßten Strafe kann mit Berufung nur dann geltend gemacht werden, wenn die Berufung zugleich aus anderen Gründen ergriffen wird: sonst `ausgeschlossen`, mit anderen Gründen erfüllt das die notwendige Bedingung (`nichtGeregelt`).
    * @key p283/abs2/satz2 -/
def anrechnungMitBerufung (berufungZugleichAusAnderenGruenden : Bool) : Ausgang :=
  if berufungZugleichAusAnderenGruenden then .nichtGeregelt else .ausgeschlossen

/-- § 283 Abs 4 Satz 1: Gegen die Entscheidung über die privatrechtlichen Ansprüche können „nur“ der Angeklagte und dessen gesetzliche Vertreter und Erben Berufung einlegen: sie haben die Befugnis (`besteht`), alle anderen, auch der Privatbeteiligte, sind `ausgeschlossen`.
    * @key p283/abs4/satz1 -/
def berufungGegenPrivatrechtlicheAnsprueche (b : Rechtsmittelwerber) : Ausgang :=
  match b with
  | .angeklagter | .gesetzlicherVertreterDesAngeklagten | .erbenDesAngeklagten => .besteht
  | _ => .ausgeschlossen

/-- § 283 Abs 4 Satz 2: Gegen die Verweisung auf den Zivilrechtsweg können nach Maßgabe des § 366 Abs 3 der Privatbeteiligte und seine Erben Berufung einlegen: Für sie entscheidet die Wertung der Voraussetzungen des § 366 Abs 3 (`ja` ist `besteht`, `nein` ist `ausgeschlossen`, `offen` bleibt `offen`); für andere Personen sagt der Satz nichts (`nichtGeregelt`).
    * @key p283/abs4/satz2 -/
def berufungGegenVerweisung (b : Rechtsmittelwerber) (voraussetzungenNach366Abs3 : Wertung) : Ausgang :=
  match b with
  | .privatbeteiligter | .erbenDesPrivatbeteiligten => vonWertungAusloesend voraussetzungenNach366Abs3
  | _ => .nichtGeregelt

/-- Beispiele zu § 283: Berufung nur gegen Strafe, privatrechtliche Ansprüche und die Feststellung, nicht gegen Schuld und nicht gegen den Freispruch wegen der Strafe; wer Berufung wegen der Strafe ergreifen kann; Anrechnung nur mit weiteren Gründen; wer gegen die privatrechtliche Entscheidung und gegen die Verweisung. -/
theorem berufung_283_beispiele :
    berufungsausspruch .strafe .schuldspruch = .besteht ∧ berufungsausspruch .strafe .freispruch = .ausgeschlossen ∧
    berufungsausspruch .privatrechtlicheAnsprueche .freispruch = .besteht ∧ berufungsausspruch .feststellungParagraph260Abs2 .schuldspruch = .besteht ∧
    berufungsausspruch .schuld .schuldspruch = .ausgeschlossen ∧ berufungsausspruch .sonstiger .schuldspruch = .ausgeschlossen ∧
    nichtigkeitsbeschwerdeGegenAusspruch .privatrechtlicheAnsprueche = .ausgeschlossen ∧ nichtigkeitsbeschwerdeGegenAusspruch .strafe = .nichtGeregelt ∧
    berufungWegenStrafe .angeklagter = .besteht ∧ berufungWegenStrafe .gesetzlicherVertreterDesAngeklagten = .besteht ∧
    berufungWegenStrafe .staatsanwaltschaft = .besteht ∧ berufungWegenStrafe .privatanklaeger = .besteht ∧
    berufungWegenStrafe .privatbeteiligter = .ausgeschlossen ∧ berufungWegenStrafe .andere = .nichtGeregelt ∧
    anrechnungMitBerufung true = .nichtGeregelt ∧ anrechnungMitBerufung false = .ausgeschlossen ∧
    berufungGegenPrivatrechtlicheAnsprueche .angeklagter = .besteht ∧ berufungGegenPrivatrechtlicheAnsprueche .gesetzlicherVertreterDesAngeklagten = .besteht ∧
    berufungGegenPrivatrechtlicheAnsprueche .erbenDesAngeklagten = .besteht ∧ berufungGegenPrivatrechtlicheAnsprueche .privatbeteiligter = .ausgeschlossen ∧
    berufungGegenPrivatrechtlicheAnsprueche .staatsanwaltschaft = .ausgeschlossen ∧
    berufungGegenVerweisung .privatbeteiligter .ja = .besteht ∧ berufungGegenVerweisung .erbenDesPrivatbeteiligten .nein = .ausgeschlossen ∧
    berufungGegenVerweisung .privatbeteiligter .offen = .offen ∧ berufungGegenVerweisung .angeklagter .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.RechtsmittelBerechtigte
