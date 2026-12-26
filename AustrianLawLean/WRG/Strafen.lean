import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.VStG.Verjaehrung

/-!
# Wasserrechtsgesetz 1959: Strafen (§ 137 WRG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. WRG (Gesetzesnummer `10010290`), BGBl. Nr. 215/1959: § 137 (`NOR40191823`). Die Liste der Bestimmungen des Gesetzes in der Fassung vom
1. Jänner 2030 trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Die heutige Fassung des § 137 gilt laut RIS seit 26. April 2017; `rahmenZiffer`, `anwendbarerAbsatz`, `nichtGerichtlichVerdraengt` und `mitverantwortlich` geben für frühere Tattage keine Antwort. `tatbestandsliste` ist nur ein Verzeichnis.

Zitate:
* **§ 137 Abs 4 WRG:** „Handlungen, die eine Umgehung der abwasserbezogenen Vorschriften dieses Bundesgesetzes oder der darauf gegründeten Verordnungen bezwecken oder zur Folge haben, sind verboten und als Übertretung nach Abs. 3 zu bestrafen.“
* **§ 137 Abs 5 Satz 1 WRG:** „Wird die strafbare Handlung beim Betrieb einer Wasseranlage begangen, so treffen die angedrohten Strafen neben dem Täter auch den Wasserberechtigten und seinen Betriebsleiter, wenn und soweit sie es bei der nach den Verhältnissen möglichen eigenen Beaufsichtigung des Betriebes oder bei der Auswahl oder der Überwachung der Aufsichtspersonen an der erforderlichen Sorgfalt haben fehlen lassen oder wenn die strafbare Handlung mit ihrem Vorwissen begangen worden ist.“
* **§ 137 Abs 5 Satz 2 WRG:** „Der Wasserberechtigte und sein Betriebsleiter sind in solchen Fällen auch dann strafbar, wenn der Täter selbst nicht bestraft werden kann.“
* **§ 137 Abs 6 WRG:** „Eine Übertretung nach Abs. 1 bis 4 ist nicht zu bestrafen, wenn sie den Tatbestand einer gerichtlich strafbaren Handlung erfüllt.“
* **§ 137 Abs 1 WRG (Einleitung, Z 16 gekürzt):** „Eine Verwaltungsübertretung begeht und ist, sofern die Tat nicht nach Abs. 2, 3 oder 4 einer strengeren Strafe unterliegt, mit einer Geldstrafe bis
  zu 3 630 € zu bestrafen, wer […] 16. ohne wasserrechtliche Bewilligung oder entgegen einer solchen eine gemäß §§ 31a oder 31c bewilligungspflichtige Maßnahme setzt oder eine bewilligungspflichtige Anlage
  errichtet oder betreibt, nach § 38 bewilligungspflichtige besondere bauliche Herstellungen vornimmt, eine nach § 40 bewilligungspflichtige Entwässerungsanlage errichtet oder betreibt, nach § 41 Abs. 1 oder
  2 bewilligungspflichtige Schutz- oder Regulierungswasserbauten errichtet, […]“
* **§ 137 Abs 2 WRG (Einleitung, Z 1, 2, 5 und 8 gekürzt):** „Eine Verwaltungsübertretung begeht und ist, sofern die Tat nicht nach Abs. 3 oder 4 einer strengeren Strafe unterliegt, mit einer Geldstrafe
  bis zu 14 530 €, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen, zu bestrafen, wer 1. ohne gemäß § 9 Abs. 1 oder 2 erforderliche wasserrechtliche Bewilligung oder entgegen einer
  solchen Tagwässer benutzt oder der Benutzung dienende Anlagen errichtet, ändert oder betreibt; 2. ohne gemäß § 10 Abs. 2 oder 3 erforderliche wasserrechtliche Bewilligung oder entgegen einer solchen
  Grundwasser erschließt oder benutzt, in den Grundwasserhaushalt eingreift, hiefür dienende Anlagen errichtet, ändert oder betreibt oder artesische Brunnen errichtet oder betreibt; […] 5. ohne Bewilligung oder
  entgegen einer solchen eine gemäß § 32 bewilligungspflichtige Einwirkung auf Gewässer oder eine gemäß § 32b bewilligungspflichtige Indirekteinleitung vornimmt; […] 8. anzeigepflichtige Maßnahmen (§§ 32b, 34, 114
  Abs. 1, 115) in Angriff nimmt, ohne diese drei Monate vorher der Wasserrechtsbehörde anzuzeigen.“
* **§ 137 Abs 3 WRG (Einleitung, Z 5, 9 und 11 gekürzt):** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu 36 340 €, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs
  Wochen, zu bestrafen, wer […] 5. nach § 38 bewilligungspflichtige besondere bauliche Herstellungen vornimmt oder nach § 41 Abs. 1 oder 2 bewilligungspflichtige Schutz- oder Regulierungswasserbauten errichtet und dadurch zu
  erheblichen Wasserverheerungen beiträgt; […] 9. in den Fällen des Abs. 2 Z 1 oder 2 (§§ 9 und 10) den Wasserhaushalt erheblich schädigt; […] 11. ohne Bewilligung oder entgegen einer solchen eine gemäß § 32 Abs. 1 und 2
  bewilligungspflichtige Einwirkung auf Gewässer vornimmt und dadurch eine erhebliche Verunreinigung der Gewässer bewirkt; […]“
* **§ 137 Abs 7 WRG:** „Die Verfolgung einer Person ist unzulässig, wenn gegen sie binnen einem Jahr von der Behörde keine Verfolgungshandlung vorgenommen worden ist. Bei Errichtung oder Änderung einer Wasseranlage ohne
  wasserrechtliche Bewilligung beginnt die Verjährung erst nach Beseitigung des konsenslosen Zustandes. […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WRG 1959 §9" --gericht Vwgh --text` und `ris.py judikatur "WRG §38" --gericht Vwgh --text` (die jeweils ersten zehn Treffer gelesen).
* **VwGH Ra 2021/07/0005 (1. 6. 2023), Rechtssatz L03:** „Nach der klaren gesetzlichen Regelung des § 137 Abs. 2 Z 1 WRG 1959 wird nicht nur eine nach § 9 Abs. 1 oder 2 bewilligungspflichtige Wasserbenutzung unter Strafe gestellt, sondern
  auch u.a. bereits die Errichtung von einer solchen Benutzung dienenden bewilligungspflichtigen Anlagen. […] Sollte eine Wasserbenutzung im Tatzeitraum tatsächlich nicht stattgefunden haben, so hat dies auf die Strafbarkeit des
  Errichters der Anlage keinen Einfluss, solange der konsenslose Zustand nicht beseitigt und damit der rechtswidrige Zustand aufrechterhalten wird.“ Das Modell ordnet die Errichtung ohne Bewilligung deshalb demselben Tatbestand zu wie
  die Benutzung (`Tatbestand.ohneBewilligungTagwasser`); die Rechtsprechung bestätigt hier den Wortlaut.
* **VwGH Ra 2024/07/0151 (22. 8. 2025), Rechtssatz L01 (ECLI:AT:VWGH:2025:RA2024070151.L01):** »Bei der Verwaltungsübertretung nach § 38 Abs. 1 iVm § 137 Abs. 1 Z 16 WRG 1959 handelt es sich um ein Ungehorsamsdelikt im Sinn von § 5 Abs. 1
  VStG, weil zum Tatbestand dieser Verwaltungsübertretung der Eintritt eines Schadens oder einer Gefahr nicht gehört, weswegen es Sache des Beschuldigten ist, glaubhaft zu machen, dass ihn an der Begehung der Verwaltungsübertretung kein
  Verschulden trifft«. Die Beweislast für das Verschulden ist nicht modelliert; der Satz erklärt aber, warum die Rechenregel keinen Erfolg verlangt: Die Strafbarkeit des Abs 1 Z 16 hängt am Tun ohne Bewilligung, nicht an einem Schaden;
  erst die erhebliche Wirkung hebt in den Strafrahmen des Abs 3 (`erheblich_nie_milder`).

* **OGH, RS0102377 (ECLI:AT:OGH0002:1996:RS0102377):** »Der Errichtung oder Änderung einer Wasseranlage ohne wasserrechtliche Bewilligung ist der Fall gleichzuhalten, daß zwar die Bewilligung erteilt, den dabei erteilten Auflagen aber nicht entsprochen wurde.« Die Eingabe `konsenslosAnlage` erfasst deshalb auch eine Anlage, deren Auflagen nicht erfüllt sind.
* **VwGH 84/07/0242 (26. 11. 1987; ECLI:AT:VWGH:1987:1984070242.X01), Stammrechtssatz 1753/66:** »Bei Übertretungen gegen § 38 (Abs 1) beginnt daher zufolge § 137 Abs 4 die Verjährung erst nach Beseitigung des konsenswidrigen Zustandes.« Zur früheren Fassung (heute Abs 7).
* **VwGH 2009/07/0153 (24. 3. 2011; ECLI:AT:VWGH:2011:2009070153.X02):** »Bei dem Tatbestand des § 137 Abs. 1 Z. 24 WRG 1959 handelt es sich um ein Dauerdelikt« Das Tatende ist dann der Tag, an dem das Verhalten aufhört; Sache der Eingabe `tatende`.

## Modellannahmen

* Die Rechenregel gibt den **Höchstbetrag** des Strafrahmens (Euro mal 100 in Cent) und die Ersatzfreiheitsstrafe zurück, nicht die Strafe im Einzelfall (Ermessen, § 19 VStG: nicht modelliert).
  „Erheblich“ (Wasserverheerungen, Schädigung des Wasserhaushalts, Verunreinigung) ist eine Eingabe.
* Der Abs 1 nennt keine Ersatzfreiheitsstrafe (`ersatzfreiheitWochen = none`, ‚im § 137 Abs 1 nicht genannt‘, nicht ‚keine‘); `ersatzfreiheitHoechstTage` wendet dann § 16 Abs 2 VStG an (höchstens zwei Wochen).
* Die Stichworte in `tatbestandsliste` sind eigene Kurzfassungen, nicht der Wortlaut.
* Die Verjährung nach Abs 7 Satz 1 und 2: Beginn der Frist ist bei einer konsenslosen Anlage der Tag der Beseitigung (Annahme: „nach Beseitigung“ als der Tag der Beseitigung, die VStG-Rechnung `VStG.Verjaehrung` beginnt an
  diesem Tag); das Fristende rechnet `verfolgungsverjaehrt` wie `VStG.Verjaehrung`: Der Aufrufer gibt den Kalender mit (`some kalender`: Verschiebung nach § 33 Abs 2 AVG auf den nächsten Werktag, so rechnet der VwGH, siehe dort; `none`: nur als Vergleich, ohne Verschiebung).
  Die Strafbarkeitsverjährung nach § 31 Abs 3 VStG (Abs 7 Satz 3) steht in `VStG.Verjaehrung`.

## Befunde

* **Drei Stufen (`stufen_beispiele`):** Konsenslos errichtete Bauten am Gewässer (§§ 38, 40, 41): bis 3 630 Euro; benutzte Tagwässer oder Grundwasser ohne Bewilligung: bis 14 530 Euro mit bis zu vier Wochen Ersatzfreiheitsstrafe;
  mit erheblicher Schädigung des Wasserhaushalts oder erheblicher Verunreinigung: bis 36 340 Euro mit bis zu sechs Wochen.
* **Erheblichkeit macht nie milder (`erheblich_nie_milder`):** Für jeden Tatbestand ist der Höchstbetrag mit „erheblich“ mindestens so hoch wie ohne; bei § 38 und § 41 steigt er ab 3 630 Euro auf 36 340 Euro (`erheblich_hebt_bei_38_und_41`), bei der Entwässerung (§ 40) kennt Abs 3
  keinen eigenen Fall (`entwaesserung_ohne_stufe_3`).
* **Verjährung läuft nicht, solange die Anlage steht (`konsenslos_nie_verjaehrt_vor_beseitigung`):** Bei einer Anlage ohne Bewilligung beginnt die Jahresfrist erst mit der Beseitigung; ohne Beseitigung ist die Verfolgung nie wegen
  Verfolgungsverjährung unzulässig (Abs 7 Satz 2).

## Spannungen

### Die Ziffern des § 137 Abs 3 springen von 11 auf 13
**Art:** Redaktion

**Stellen:** § 137 Abs 3 WRG

**Wortlaut:** Auf Z 11 folgt „13.“ mit dem RIS-Hinweis „(Anm.: richtig: 12.)“ (`NOR40191823`).

**Rechtsprechung:** Keine gesucht; der Hinweis stammt aus der Dokumentation.

**Modell:** `WRG.Strafen.tatbestandsliste` führt die Ziffer wie kundgemacht als 13.

## Nicht modelliert

* Ob eine einzelne Ziffer erfüllt ist, ist Sachverhalt; `tatbestandsliste` nennt nur die Ziffern und ihren Gegenstand. Die Strafbemessung im Rahmen (VStG), die Verwendung der Geldstrafen (Abs 8) und die Aussetzung nach § 30 Abs 2 VStG (Abs 7 Satz 3) sind nicht gerechnet. Der Auftrag zur Herstellung steht in `WRG.Herstellung138`.

@nicht-modelliert p137/abs7/satz3: Aussetzungszeiten rechnet `VStG.Verjaehrung`, hier nicht.
@nicht-modelliert p137/abs8: Verwendung der Geldstrafen durch den Landeshauptmann, keine Folge für Betroffene.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 137 WRG (Strafrahmen in Cent, Tatbestände, Verjährung), VwGH Ra 2021/07/0005, Ra 2024/07/0151, OGH RS0102377 | `erheblich_nie_milder`, `erheblich_hebt_bei_38_und_41`, `entwaesserung_ohne_stufe_3`, `stufen_beispiele`, `benutzung_strenger_als_bau`, `wrg_strafen137_vorrang`, `wrg_strafen137_tabelle`

namespace AustrianLawLean.WRG.Strafen

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VStG.Verjaehrung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Strafrahmen nach § 137 WRG: der Höchstbetrag der Geldstrafe in Cent und die Ersatzfreiheitsstrafe in Wochen, soweit sie im Absatz genannt ist. -/
structure Strafrahmen where
  /-- Höchstbetrag der Geldstrafe in Cent. -/
  hoechstCent : Nat
  /-- Ersatzfreiheitsstrafe bis zu so vielen Wochen; `none`: im Absatz nicht genannt. -/
  ersatzfreiheitWochen : Option Nat
  deriving DecidableEq, Repr

/-- § 137 Abs 1 WRG: Geldstrafe bis zu 3 630 € (363 000 Cent); der Absatz nennt keine Ersatzfreiheitsstrafe. -/
def abs1 : Strafrahmen := ⟨363000, none⟩

/-- § 137 Abs 2 WRG: Geldstrafe bis zu 14 530 € (1 453 000 Cent), Ersatzfreiheitsstrafe bis zu vier Wochen. -/
def abs2 : Strafrahmen := ⟨1453000, some 4⟩

/-- § 137 Abs 3 WRG: Geldstrafe bis zu 36 340 € (3 634 000 Cent), Ersatzfreiheitsstrafe bis zu sechs Wochen. -/
def abs3 : Strafrahmen := ⟨3634000, some 6⟩

/-- Die Tatbestände (Auswahl) des § 137, die ohne Bewilligung begangen werden. -/
inductive Tatbestand where
  /-- Nach § 38 bewilligungspflichtige besondere bauliche Herstellungen (Abs 1 Z 16; Abs 3 Z 5 bei erheblichen Wasserverheerungen). -/
  | ohneBewilligungParagraph38
  /-- Nach § 40 bewilligungspflichtige Entwässerungsanlage (Abs 1 Z 16). -/
  | ohneBewilligungParagraph40
  /-- Nach § 41 Abs 1 oder 2 bewilligungspflichtige Schutz- oder Regulierungswasserbauten (Abs 1 Z 16; Abs 3 Z 5 bei erheblichen Wasserverheerungen). -/
  | ohneBewilligungParagraph41
  /-- Benutzung von Tagwässern oder Errichtung der Anlagen ohne Bewilligung nach § 9 Abs 1 oder 2 (Abs 2 Z 1; Abs 3 Z 9 bei erheblicher Schädigung des Wasserhaushalts). -/
  | ohneBewilligungTagwasser
  /-- Erschließung oder Benutzung von Grundwasser, Eingriff in den Grundwasserhaushalt oder artesischer Brunnen ohne Bewilligung nach § 10 Abs 2 oder 3 (Abs 2 Z 2; Abs 3 Z 9). -/
  | ohneBewilligungGrundwasser
  /-- Einwirkung auf Gewässer ohne Bewilligung nach § 32 (Abs 2 Z 5; Abs 3 Z 11 bei erheblicher Verunreinigung). -/
  | einwirkungOhneBewilligung
  /-- Anzeigepflichtige Maßnahme ohne Anzeige drei Monate vorher (Abs 2 Z 8). -/
  | anzeigepflichtigeMassnahmeOhneAnzeige
  deriving DecidableEq, Repr

/-- § 137 Abs 1 bis 3 WRG: Der Strafrahmen für den Tatbestand. `erheblich` meint die Folge, die den Abs 3 auslöst: erhebliche Wasserverheerungen (§ 38, § 41), erhebliche Schädigung des Wasserhaushalts (§ 9, § 10)
    oder erhebliche Verunreinigung (§ 32). Für § 40 und die Anzeige kennt Abs 3 keinen eigenen Fall. -/
def strafrahmen (t : Tatbestand) (erheblich : Bool) : Strafrahmen :=
  match t with
  | .ohneBewilligungParagraph38 => if erheblich then abs3 else abs1
  | .ohneBewilligungParagraph40 => abs1
  | .ohneBewilligungParagraph41 => if erheblich then abs3 else abs1
  | .ohneBewilligungTagwasser => if erheblich then abs3 else abs2
  | .ohneBewilligungGrundwasser => if erheblich then abs3 else abs2
  | .einwirkungOhneBewilligung => if erheblich then abs3 else abs2
  | .anzeigepflichtigeMassnahmeOhneAnzeige => abs2

/-- Die Absätze mit Tatbeständen: Abs 1, 2 und 3 haben eigene Strafrahmen; Abs 4 wird wie Abs 3 bestraft. -/
inductive Absatz where
  | abs1
  | abs2
  | abs3
  deriving DecidableEq, Repr

/-- Der Strafrahmen eines Absatzes. -/
def Absatz.rahmen : Absatz → Strafrahmen
  | .abs1 => Strafen.abs1
  | .abs2 => Strafen.abs2
  | .abs3 => Strafen.abs3

/-- Verzeichnis (keine Rechenregel): die Ziffern des § 137 Abs 1 bis 3 mit Stichworten, die eigene Kurzfassungen sind. Gerechnet wird nur der Strafrahmen je Ziffer (`rahmenZiffer`); ob eine Ziffer erfüllt ist, ist Sachverhalt. -/
def tatbestandsliste : Absatz → List (Nat × String)
  | .abs1 => [(1, "Anzeige oder Meldung nicht erstattet"), (2, "Laichschonstätte gestört"), (3, "Winterlager gestört"), (4, "Betretungsverbot missachtet"),
      (5, "Auftrag zu Vorkehrungen, Instandhaltung, Mängelbehebung oder Alternativauftrag nicht erfüllt"), (6, "Duldungspflicht verletzt"), (7, "Aufsichtsorgan behindert"),
      (8, "Verzeichnis der Einleiter nicht geführt"), (9, "Überwachungsdaten nicht übermittelt"), (10, "Zweck der Wasserbenutzung geändert"), (11, "Staumaß nicht hergestellt oder erhalten"),
      (12, "Stauhöhe nicht eingehalten"), (13, "Sofortmaßnahmen bei Gefahr unterlassen"), (14, "Verantwortliche nicht bestellt"), (15, "Schutz- oder Sanierungsanordnung missachtet"),
      (16, "ohne Bewilligung oder entgegen einer solchen Maßnahme gesetzt, Anlage errichtet oder betrieben"), (17, "natürlichen Abfluss eigenmächtig geändert"), (18, "Räumungsarbeiten entgegen § 41 Abs 4"),
      (19, "verbotene Ablagerung"), (20, "Erhaltungspflicht vernachlässigt"), (21, "Betrieb vor Überprüfung entgegen Auflage"), (22, "Nachweise oder Befunde nicht vorgelegt"),
      (23, "Überwachungspflichten grob vernachlässigt"), (24, "Kanaleinleitung ohne Zustimmung oder über den Grenzwerten und Abweichungen"), (25, "Räumung oder Spülung ohne oder entgegen der Bewilligung beeinträchtigt Gewässer")]
  | .abs2 => [(1, "ohne Bewilligung oder entgegen einer solchen Tagwässer benutzt oder Anlagen errichtet, geändert oder betrieben"), (2, "ohne Bewilligung oder entgegen einer solchen Grundwasser erschlossen, benutzt oder eingegriffen, Anlagen oder artesische Brunnen errichtet oder betrieben"), (3, "Anpassungs- oder Sicherungsauftrag nicht erfüllt"),
      (4, "Gefahr der Verunreinigung durch Sorglosigkeit"), (5, "Einwirkung oder Indirekteinleitung ohne Bewilligung oder entgegen einer solchen"), (6, "Wasserverheerung durch missachteten Instandhaltungsauftrag"),
      (7, "Auflagen nicht eingehalten"), (8, "anzeigepflichtige Maßnahme ohne Anzeige")]
  | .abs3 => [(1, "Stauhöhe nicht eingehalten mit Gefahr"), (2, "Auftrag nicht befolgt mit Gefahr"), (3, "Kanaleinleitung schädigt Anlage oder Gewässer"),
      (4, "Schutzanordnung missachtet mit Gefahr"), (5, "Bau ohne Bewilligung trägt zu Wasserverheerungen bei"), (6, "Räumung oder Spülung mit Gefahr"),
      (7, "vorübergehender Eingriff schädigt Wasserhaushalt erheblich"), (8, "Auftrag nach § 138 Abs 1 nicht befolgt"), (9, "in den Fällen des Abs 2 Z 1 oder 2 den Wasserhaushalt erheblich geschädigt"),
      (10, "erhebliche Verunreinigung vorsätzlich oder aus auffallender Sorglosigkeit"), (11, "Einwirkung ohne Bewilligung oder entgegen einer solchen mit erheblicher Verunreinigung"), (13, "verbotene Stoffe eingeleitet")]

/-- Die heutige Fassung gilt seit 26. April 2017. -/
def stand137 : Datum := ⟨2017, 4, 26⟩

/-- Der Strafrahmen einer Ziffer am Tattag; `none`: vor der Fassung oder keine solche Ziffer.
    @key p137/abs1/satz1
    @key p137/abs1/z1
    @key p137/abs1/z2
    @key p137/abs1/z3
    @key p137/abs1/z4
    @key p137/abs1/z5
    @key p137/abs1/z6
    @key p137/abs1/z7
    @key p137/abs1/z8
    @key p137/abs1/z9
    @key p137/abs1/z10
    @key p137/abs1/z11
    @key p137/abs1/z12
    @key p137/abs1/z13
    @key p137/abs1/z14
    @key p137/abs1/z15
    @key p137/abs1/z16
    @key p137/abs1/z17
    @key p137/abs1/z18
    @key p137/abs1/z19
    @key p137/abs1/z20
    @key p137/abs1/z21
    @key p137/abs1/z22
    @key p137/abs1/z23
    @key p137/abs1/z24
    @key p137/abs1/z25/satz1
    @key p137/abs1/z25/satz2
    @key p137/abs2/satz1
    @key p137/abs2/z1
    @key p137/abs2/z2
    @key p137/abs2/z3
    @key p137/abs2/z4
    @key p137/abs2/z5
    @key p137/abs2/z6
    @key p137/abs2/z7
    @key p137/abs2/z8
    @key p137/abs3/satz1
    @key p137/abs3/z1
    @key p137/abs3/z2
    @key p137/abs3/z3
    @key p137/abs3/z4
    @key p137/abs3/z5
    @key p137/abs3/z6
    @key p137/abs3/z7
    @key p137/abs3/z8
    @key p137/abs3/z9
    @key p137/abs3/z10
    @key p137/abs3/z11
    @key p137/abs3/z13 -/
def rahmenZiffer (tattag : Datum) (a : Absatz) (z : Nat) : Option Strafrahmen :=
  if AustrianLawLean.Grundlagen.Datum.lt tattag stand137 then none
  else if (tatbestandsliste a).any (·.1 == z) then some a.rahmen else none

/-- Welcher Absatz angewendet wird. -/
inductive Anwendung where
  | keiner
  | nach (a : Absatz)
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis nur für Taten ab `stand137`. -/
def abStand137 {α : Type} (tattag : Datum) (x : α) : Option α := if AustrianLawLean.Grundlagen.Datum.lt tattag stand137 then none else some x

/-- § 137 Abs 1 bis 4: Die strengere Strafe geht vor („sofern die Tat nicht nach Abs. 2, 3 oder 4 einer strengeren Strafe unterliegt“); die Umgehung nach Abs 4 wird wie Abs 3 bestraft.
    @key p137/abs4 -/
def anwendbarerAbsatz (tattag : Datum) (abs1Erfuellt abs2Erfuellt abs3Erfuellt umgehung : Wertung) : Option Anwendung :=
  abStand137 tattag (match abs3Erfuellt.oder umgehung with
  | .ja => .nach .abs3
  | .offen => .offen
  | .nein => match abs2Erfuellt with
    | .ja => .nach .abs2
    | .offen => .offen
    | .nein => match abs1Erfuellt with
      | .ja => .nach .abs1
      | .offen => .offen
      | .nein => .keiner)

/-- § 137 Abs 6: Wird der Verwaltungstatbestand nicht durch eine gerichtlich strafbare Handlung verdrängt? Nur diese Frage; Verschulden und Verjährung sind nicht geprüft.
    @key p137/abs6 -/
def nichtGerichtlichVerdraengt (tattag : Datum) (verwaltungstatbestand gerichtlichStrafbar : Wertung) : Option Wertung :=
  abStand137 tattag (verwaltungstatbestand.und gerichtlichStrafbar.nicht)

/-- § 137 Abs 5: Trifft die Strafe neben dem Täter auch den Wasserberechtigten oder Betriebsleiter? `sorgfaltFehlt`: bei Aufsicht, Auswahl oder Überwachung. Das hängt nicht davon ab, ob der Täter selbst bestraft werden kann (Satz 2).
    @key p137/abs5/satz1
    @key p137/abs5/satz2 -/
def mitverantwortlich (tattag : Datum) (beimBetrieb sorgfaltFehlt vorwissen : Wertung) : Option Wertung :=
  abStand137 tattag (beimBetrieb.und (sorgfaltFehlt.oder vorwissen))

/-- Höchstdauer der Ersatzfreiheitsstrafe in Tagen: wie im Absatz genannt, sonst nach § 16 Abs 2 VStG zwei Wochen. -/
def ersatzfreiheitHoechstTage (a : Absatz) : Nat :=
  match a.rahmen.ersatzfreiheitWochen with
  | some w => w * 7
  | none => AustrianLawLean.VStG.Strafverfahren.ersatzfreiheitsstrafeHoechstTage none none

/-- Die strengere Stufe geht vor, eine offene höhere Stufe lässt offen. -/
theorem wrg_strafen137_vorrang :
    anwendbarerAbsatz stand137 .ja .ja .ja .nein = some (.nach .abs3) ∧ anwendbarerAbsatz stand137 .ja .ja .nein .nein = some (.nach .abs2) ∧ anwendbarerAbsatz stand137 .ja .nein .nein .nein = some (.nach .abs1) ∧
    anwendbarerAbsatz stand137 .nein .nein .nein .ja = some (.nach .abs3) ∧ anwendbarerAbsatz stand137 .ja .ja .offen .nein = some .offen ∧ anwendbarerAbsatz stand137 .ja .offen .nein .nein = some .offen ∧
    anwendbarerAbsatz stand137 .offen .nein .nein .nein = some .offen ∧ anwendbarerAbsatz stand137 .nein .nein .nein .nein = some .keiner ∧ anwendbarerAbsatz ⟨2017, 4, 25⟩ .ja .nein .nein .nein = none ∧
    nichtGerichtlichVerdraengt stand137 .ja .ja = some .nein ∧ nichtGerichtlichVerdraengt stand137 .ja .nein = some .ja ∧ nichtGerichtlichVerdraengt stand137 .ja .offen = some .offen ∧ nichtGerichtlichVerdraengt ⟨2017, 4, 25⟩ .ja .nein = none := by decide

/-- Alternativauftrag nicht erfüllt: Abs 1 Z 5; Auftrag nach § 138 Abs 1 nicht befolgt: Abs 3 Z 8; die Ziffer 12 gibt es in Abs 3 nicht; vor der Fassung keine Antwort. Ersatzfreiheit: zwei, vier und sechs Wochen. -/
theorem wrg_strafen137_tabelle :
    rahmenZiffer ⟨2026, 1, 1⟩ .abs1 5 = some abs1 ∧ rahmenZiffer ⟨2026, 1, 1⟩ .abs3 8 = some abs3 ∧ rahmenZiffer ⟨2026, 1, 1⟩ .abs3 13 = some abs3 ∧
    rahmenZiffer ⟨2026, 1, 1⟩ .abs3 12 = none ∧ rahmenZiffer ⟨2026, 1, 1⟩ .abs1 26 = none ∧ rahmenZiffer ⟨2017, 4, 25⟩ .abs1 5 = none ∧
    ersatzfreiheitHoechstTage .abs1 = 14 ∧ ersatzfreiheitHoechstTage .abs2 = 28 ∧ ersatzfreiheitHoechstTage .abs3 = 42 ∧
    mitverantwortlich stand137 .ja .nein .ja = some .ja ∧ mitverantwortlich stand137 .ja .ja .nein = some .ja ∧ mitverantwortlich stand137 .ja .nein .nein = some .nein ∧ mitverantwortlich stand137 .nein .ja .ja = some .nein ∧
    mitverantwortlich ⟨2017, 4, 25⟩ .ja .ja .ja = none := by decide

/-- § 137 Abs 7 Satz 1 und 2 WRG: Beginn der Verjährungsfrist. Bei einer Anlage ohne Bewilligung beginnt sie nach Beseitigung des konsenslosen Zustands (`none`: noch nicht beseitigt, die Frist
    läuft noch nicht); sonst mit dem Ende der Tat (§ 31 Abs 1 VStG).
    @key p137/abs7/satz2 -/
def verjaehrungsbeginn (tatende : Datum) (konsenslosAnlage : Bool) (beseitigung : Option Datum) : Option Datum :=
  if konsenslosAnlage then beseitigung else some tatende

/-- § 137 Abs 7 WRG mit § 31 Abs 1 VStG: Ist die Verfolgung wegen Verfolgungsverjährung unzulässig? Sie ist es, wenn die Jahresfrist abgelaufen ist (letzter Tag vor `heute`) und binnen der Frist keine Verfolgungshandlung
    vorgenommen wurde. Beginnt die Frist (noch) nicht, ist die Verfolgung nicht verjährt. `kalender = some k`: Das Fristende wird nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben (so rechnet der VwGH, siehe
    `VStG.Verjaehrung.verfolgungsfristEnde`); `none`: ohne Verschiebung (nur Vergleichswert, das Ende ist nie später als mit Verschiebung).
    @key p137/abs7/satz1 -/
def verfolgungsverjaehrt (kalender : Option Kalender) (tatende : Datum) (konsenslosAnlage : Bool) (beseitigung : Option Datum) (handlungen : List Tag) (heute : Tag) : Bool :=
  match verjaehrungsbeginn tatende konsenslosAnlage beseitigung with
  | none => false
  | some beginn =>
      let t : Tat := { abgeschlossen := beginn }
      !verfolgungszeitig kalender t handlungen && decide (verfolgungsfristEnde kalender t < heute)

/-- Die Erheblichkeit macht den Strafrahmen nie milder: Für jeden Tatbestand ist der Höchstbetrag mit „erheblich“ mindestens so hoch wie ohne (§ 137 Abs 3 gegen Abs 1 und 2; Zahlenvergleich der Rahmen, ausgewiesen). -/
theorem erheblich_nie_milder (t : Tatbestand) : (strafrahmen t false).hoechstCent ≤ (strafrahmen t true).hoechstCent := by
  cases t <;> decide

/-- Bei § 38 und § 41 hebt die Erheblichkeit den Höchstbetrag von 3 630 € auf 36 340 € (§ 137 Abs 1 Z 16 gegen Abs 3 Z 5). -/
theorem erheblich_hebt_bei_38_und_41 :
    strafrahmen .ohneBewilligungParagraph38 false = abs1 ∧ strafrahmen .ohneBewilligungParagraph38 true = abs3 ∧
    strafrahmen .ohneBewilligungParagraph41 false = abs1 ∧ strafrahmen .ohneBewilligungParagraph41 true = abs3 := by decide

/-- Bei der Entwässerung (§ 40) und bei der Anzeige hat die Erheblichkeit keine Wirkung: Abs 3 nennt diese Fälle nicht (Definitionssatz, ausgewiesen: entfaltet `strafrahmen`). -/
theorem entwaesserung_ohne_stufe_3 :
    strafrahmen .ohneBewilligungParagraph40 true = abs1 ∧ strafrahmen .anzeigepflichtigeMassnahmeOhneAnzeige true = abs2 := by decide

/-- Die drei Stufen und ihre Beträge: 3 630 €, 14 530 € und 36 340 € (je 100 Cent), Ersatzfreiheitsstrafe 4 und 6 Wochen; die Stufe 1 hat keine genannte. Alle drei Rahmen kommen vor. -/
theorem stufen_beispiele :
    (strafrahmen .ohneBewilligungParagraph40 false).hoechstCent = 3630 * 100 ∧ (strafrahmen .ohneBewilligungGrundwasser false).hoechstCent = 14530 * 100 ∧
    (strafrahmen .einwirkungOhneBewilligung true).hoechstCent = 36340 * 100 ∧ (strafrahmen .ohneBewilligungTagwasser false).ersatzfreiheitWochen = some 4 ∧
    (strafrahmen .ohneBewilligungTagwasser true).ersatzfreiheitWochen = some 6 ∧ (strafrahmen .ohneBewilligungParagraph40 false).ersatzfreiheitWochen = none := by decide

/-- Wer eine Wasserbenutzung ohne Bewilligung betreibt, riskiert mehr als bei einem Bau nach § 38, § 40 oder § 41 ohne Bewilligung, solange der Bau keine erhebliche Wirkung hat (14 530 € gegen 3 630 €, § 137 Abs 2 gegen Abs 1; Zahlenvergleich, ausgewiesen). -/
theorem benutzung_strenger_als_bau :
    (strafrahmen .ohneBewilligungParagraph38 false).hoechstCent < (strafrahmen .ohneBewilligungTagwasser false).hoechstCent ∧
    (strafrahmen .ohneBewilligungParagraph40 false).hoechstCent < (strafrahmen .ohneBewilligungGrundwasser false).hoechstCent := by decide

/-- Bei einer konsenslosen Anlage, die nicht beseitigt ist, ist die Verfolgung nie verjährt, wann auch immer `heute` ist (§ 137 Abs 7 Satz 2: Verjährung beginnt erst nach Beseitigung; Definitionssatz, ausgewiesen:
    entfaltet `verfolgungsverjaehrt` und `verjaehrungsbeginn`). -/
theorem konsenslos_nie_verjaehrt_vor_beseitigung (k : Option Kalender) (tatende : Datum) (handlungen : List Tag) (heute : Tag) :
    verfolgungsverjaehrt k tatende true none handlungen heute = false := by
  simp [verfolgungsverjaehrt, verjaehrungsbeginn]

/-- Beispiele (ohne Verschiebung, `kalender = none`): Bau ohne Bewilligung 2024 abgeschlossen (15. 6. 2024), nicht beseitigt, keine Verfolgungshandlung: am 1. 12. 2026 nicht verjährt (Beginn fehlt); Anlage am 1. 3. 2026
    beseitigt, keine Handlung, am 1. 12. 2026 noch nicht verjährt, am 10. 3. 2027 verjährt; mit einer Verfolgungshandlung am 1. 9. 2026 am 10. 3. 2027 nicht verjährt; eine andere Tat (Tatende 15. 6. 2024, keine Anlage)
    ist am 1. 12. 2026 verjährt. Beide Ausgänge kommen vor. -/
theorem verjaehrung_beispiele :
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ true none [] (tagNr 2026 12 1) = false ∧
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ true (some ⟨2026, 3, 1⟩) [] (tagNr 2026 12 1) = false ∧
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ true (some ⟨2026, 3, 1⟩) [] (tagNr 2027 3 10) = true ∧
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ true (some ⟨2026, 3, 1⟩) [tagNr 2026 9 1] (tagNr 2027 3 10) = false ∧
    verfolgungsverjaehrt none ⟨2024, 6, 15⟩ false none [] (tagNr 2026 12 1) = true := by decide

/-- Das Fristende am Wochenende (Review AP 139): Die Tat endet am Freitag, 4. 12. 2026; die Jahresfrist endet rechnerisch am Samstag, 4. 12. 2027, mit der Verschiebung nach § 33 Abs 2 AVG am Montag, 6. 12. 2027
    (so der VwGH, siehe `VStG.Verjaehrung.fristende_samstag`). Ohne Verschiebung wäre die Verfolgung am Montag schon verjährt, mit Verschiebung ist sie es erst am Dienstag, 7. 12. 2027. Beide Rechnungen kommen vor. -/
theorem verjaehrung_wochenende :
    verfolgungsverjaehrt none ⟨2026, 12, 4⟩ false none [] (tagNr 2027 12 6) = true ∧
    verfolgungsverjaehrt (some {}) ⟨2026, 12, 4⟩ false none [] (tagNr 2027 12 6) = false ∧
    verfolgungsverjaehrt (some {}) ⟨2026, 12, 4⟩ false none [] (tagNr 2027 12 7) = true := by decide

/-- Die Ziffern je Absatz wie kundgemacht (Abs 3 ohne 12), und die Fassung gilt ab dem 26. April 2017 selbst. -/
theorem wrg_strafen137_ziffern :
    (tatbestandsliste .abs1).map (·.1) = List.range' 1 25 ∧ (tatbestandsliste .abs2).map (·.1) = List.range' 1 8 ∧
    (tatbestandsliste .abs3).map (·.1) = List.range' 1 11 ++ [13] ∧ rahmenZiffer ⟨2017, 4, 26⟩ .abs1 5 = some abs1 := by decide +kernel

/-- Einwirkung ohne Bewilligung ohne erhebliche Verunreinigung: Rahmen des Abs 2. -/
theorem wrg_strafen137_einwirkung : strafrahmen .einwirkungOhneBewilligung false = abs2 := by decide

end AustrianLawLean.WRG.Strafen
