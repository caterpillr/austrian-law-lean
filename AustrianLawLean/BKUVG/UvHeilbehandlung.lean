import AustrianLawLean.ASVG.RehabilitationUnfall198
import AustrianLawLean.ASVG.Unfallheilbehandlung189
import AustrianLawLean.BKUVG.UvAllgemein

/-!
# B-KUVG Unfallversicherung: Verhütung, Unfallheilbehandlung, Versagung, Rehabilitation, Hilfsmittel (§§ 95a bis 100)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 95a (`NOR12095576`), § 96 (`NOR40062263`), § 97 (`NOR12095578`), § 98 (`NOR12095579`), § 99 (`NOR12095580`), § 99a (`NOR12095581`), § 99b (`NOR12095582`),
§ 99c (`NOR12095583`), § 99d (`NOR12095584`), § 99e (`NOR12095585`), § 100 (`NOR12095586`).

Zitate:
* **§ 96 Abs 3 Satz 2:** „Ein Behandlungsbeitrag bzw. eine Rezeptgebühr darf nicht eingehoben werden.“
* **§ 99 Satz 1:** „Befolgt der Versehrte eine die Unfallheilbehandlung betreffende Anordnung nicht und wird dadurch seine Erwerbsfähigkeit ungünstig beeinflußt, so kann ihm die Versehrtenrente auf Zeit ganz oder teilweise versagt werden, wenn er vorher auf die Folgen seines Verhaltens schriftlich hingewiesen worden ist.“
* **§ 100 Abs 3 Satz 2:** „Vor Ablauf der festgesetzten Gebrauchsdauer besteht der Anspruch auf Ersatz oder Erneuerung nur, wenn der Versehrte glaubhaft macht, daß ihn an der Beschädigung, Unbrauchbarkeit oder dem Verlust des Hilfsmittels kein Verschulden trifft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Beim OGH (Justiz, Rechtssätze) abgefragt zu §§ 96 und 99: keine Treffer. §§ 95a, 97, 98, 99a bis 99e und 100 nicht mit der richtigen Normbezeichnung abgefragt; VwGH nicht
abgefragt.

## Spannungen

**§ 99 verlangt keinen Grund für das Verhalten.** § 197 ASVG versagt die Rente nur bei Nichtbefolgung „ohne triftigen Grund“; im B-KUVG fehlt das. Das Modell fragt
nicht danach; ein Grund kann nur im Ermessen („kann“) eine Rolle spielen.

## Befunde

* **Für die Unfallheilbehandlung darf weder ein Behandlungsbeitrag noch eine Rezeptgebühr eingehoben werden (`bkuvg_96_kein_beitrag`).**
* **Die Versehrtenrente kann nur versagt werden, wenn vorher schriftlich auf die Folgen hingewiesen wurde (`bkuvg_99_hinweis`).**
* **Schadhafte Hilfsmittel werden ersetzt; vor Ablauf der Gebrauchsdauer nur ohne Verschulden (`bkuvg_100_verschulden`).**

## Annahmen

* Der Personenkreis sind die nach diesem Gesetz Unfallversicherten; § 117 (Z 25 bis 37) prüft `BKUVG.UvAllgemein.regime`.
* Die Satzung (Fahrt- und Transportkosten, § 96 Abs 2) ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10008215/p96/abs1: Zielbestimmung der Unfallheilbehandlung ohne eigene Rechtsfolge; Dauer und Art regeln § 96 Abs 2 und § 97.
* @nicht-modelliert 10008215/p96/abs4: Grundsatzbestimmung für die Länder über die Beziehungen zu den Krankenanstalten.
* @nicht-modelliert 10008215/p99/t1/satz2: Maßstab des Ermessens bei Dauer und Umfang der Versagung; eine Rechtsfolge folgt nicht.
* @nicht-modelliert 10008215/p99a/abs1: Ziel der beruflichen Maßnahmen ohne eigenen Anspruch.
* @nicht-modelliert 10008215/p99b/abs1/satz2: Kostenersatz zwischen Anstalt und Arbeitsmarktservice.
* @nicht-modelliert 10008215/p99b/abs2: Vereinbarung von Pauschbeträgen zwischen Anstalt und Arbeitsmarktservice.
* @nicht-modelliert 10008215/p99c/abs1: Begriffsbestimmung der sozialen Maßnahmen ohne eigenen Anspruch.
* @nicht-modelliert 10008215/p99c/abs4: Förderung gemeinnütziger Einrichtungen, kein Anspruch Versehrter.
* @nicht-modelliert 10008215/p99d/t1/satz2: Informationspflicht der Anstalt ohne eigene Rechtsfolge.
* @nicht-modelliert 10008215/p99d/t1/satz3: Mitwirkungsobliegenheit ohne in diesem Paragraphen genannte Folge.
* @nicht-modelliert 10008215/p99e/t1/satz1: Koordinationspflicht zwischen Trägern und Einrichtungen.
* @nicht-modelliert 10008215/p99e/t1/satz2: Verweis auf § 307c ASVG (Koordination), Verhältnis zwischen Trägern.
* @nicht-modelliert 10008215/p100/abs1/satz2: Anpassung der Hilfsmittel an die Verhältnisse, unbestimmter Maßstab ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95a bis 100 B-KUVG (Unfallheilbehandlung, Rehabilitation, Hilfsmittel) | `bkuvg_96_kein_beitrag`, `bkuvg_97_dauer`, `bkuvg_99_hinweis`, `bkuvg_99a_beruf`, `bkuvg_100_verschulden`

namespace AustrianLawLean.BKUVG.UvHeilbehandlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.RehabilitationUnfall198 (Stand)
open AustrianLawLean.BKUVG.Pflichtversicherung (Nr)
open AustrianLawLean.BKUVG.UvAllgemein (regime)

/-- § 95a: Die Anstalt kann die vorbeugende Betreuung der von Berufskrankheiten bedrohten Versicherten durchführen. Personenkreis: nach diesem Gesetz Unfallversicherte; für
    § 1 Abs 1 Z 25 bis 37 `offen`.
    @key p95a/t1 -/
def vorbeugung (nr : Nr) (bedrohtVonBerufskrankheit : Bool) : Stand :=
  if regime nr ≠ .dieses then .offen
  else if bedrohtVonBerufskrankheit then .kann else .nichtErfasst

/-- Leistungen der Unfallheilbehandlung (§ 96 Abs 2). -/
inductive Art where
  | aerztlicheHilfe
  | heilmittel
  | heilbehelfe
  | anstaltspflege
  | sonstige
  deriving DecidableEq, Repr

/-- § 96 Abs 2: Gehört die Art zur Unfallheilbehandlung? „insbesondere“: Nichtgenanntes ist offen.
    @key p96/abs2/satz1 @key p96/abs2/z1 @key p96/abs2/z2 @key p96/abs2/z3 @key p96/abs2/z4 -/
def gehoertZurHeilbehandlung : Art → Wertung
  | .sonstige => offen
  | _ => ja

/-- § 96 Abs 2 Schlussteil: Reise- und Transportkosten „können“ in diesen Fällen und bei der Anpassung von Hilfsmitteln nach Maßgabe der Satzung übernommen werden (`satzung`).
    @key p96/abs2/s1 -/
def reisekosten (imFall : Bool) (satzung : Wertung) : AustrianLawLean.ASVG.Unfallheilbehandlung189.Stand :=
  AustrianLawLean.ASVG.Unfallheilbehandlung189.reisekosten imFall satzung

/-- Die Kostenbeiträge, die § 96 Abs 3 Satz 2 nennt. -/
inductive Beitragsart where
  | behandlungsbeitrag
  | rezeptgebuehr
  | andererKostenanteil
  deriving DecidableEq, Repr

/-- § 96 Abs 3: Behandlungsbeitrag und Rezeptgebühr dürfen bei der Unfallheilbehandlung nicht eingehoben werden (`some 0`); über andere Kostenanteile sagt der Satz nichts (`none`).
    @key p96/abs3/satz1 @key p96/abs3/satz2 -/
def beitragCent : Beitragsart → Option Nat
  | .behandlungsbeitrag => some 0
  | .rezeptgebuehr => some 0
  | .andererKostenanteil => none

/-- Befund: Weder Behandlungsbeitrag noch Rezeptgebühr; zu anderen Kostenanteilen schweigt der Satz. -/
theorem bkuvg_96_kein_beitrag :
    beitragCent .behandlungsbeitrag = some 0 ∧ beitragCent .rezeptgebuehr = some 0 ∧ beitragCent .andererKostenanteil = none := by decide

/-- Befund: Die genannten Leistungen gehören dazu, andere sind offen; die Reisekosten hängen an der Satzung. -/
theorem bkuvg_96_leistungen :
    gehoertZurHeilbehandlung .aerztlicheHilfe = ja ∧ gehoertZurHeilbehandlung .heilmittel = ja ∧ gehoertZurHeilbehandlung .heilbehelfe = ja ∧
    gehoertZurHeilbehandlung .anstaltspflege = ja ∧ gehoertZurHeilbehandlung .sonstige = offen ∧
    reisekosten true ja = .kann ∧ reisekosten true nein = .ausgeschlossen ∧ reisekosten false ja = .nichtErfasst := by decide

/-- § 97: Die Unfallheilbehandlung wird so lange und so oft gewährt, als Besserung, Steigerung der Erwerbsfähigkeit oder Verhütung einer Verschlimmerung sie erfordern.
    @key p97/t1 -/
def dauer (nr : Nr) (besserung steigerung verschlimmerungsschutz : Wertung) : Wertung :=
  UvAllgemein.fuerDiesesGesetz nr (AustrianLawLean.ASVG.Unfallheilbehandlung189.dauer besserung steigerung verschlimmerungsschutz)

/-- Befund: Ein Grund genügt; ohne Grund endet die Behandlung. -/
theorem bkuvg_97_dauer :
    dauer (.z 1) nein nein nein = nein ∧ dauer (.z 1) ja nein nein = ja ∧ dauer (.z 1) nein ja nein = ja ∧ dauer (.z 1) nein nein ja = ja ∧
    dauer (.z 25) ja ja ja = offen := by decide

/-- § 98: Während einer Unfallheilbehandlung kann die Anstalt eine besondere Unterstützung gewähren, auch für den Transport an den Wohnsitz.
    @key p98/t1 -/
def unterstuetzung (nr : Nr) (inBehandlung : Bool) : Stand :=
  if regime nr ≠ .dieses then .offen else if inBehandlung then .kann else .nichtErfasst

/-- § 99 Satz 1: Versagung der Versehrtenrente. `nichtBefolgt`: eine die Unfallheilbehandlung betreffende Anordnung; `unguenstig`: dadurch wird die Erwerbsfähigkeit
    ungünstig beeinflusst; `hingewiesen`: vorher schriftlich auf die Folgen hingewiesen. Bei allen drei `kann`.
    @key p99/t1/satz1 -/
def versagung (nr : Nr) (nichtBefolgt : Bool) (unguenstig : Wertung) (hingewiesen : Bool) : Stand :=
  if regime nr ≠ .dieses then .offen
  else if !nichtBefolgt || !hingewiesen then .ausgeschlossen
  else match unguenstig with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Befund: Ohne schriftlichen Hinweis oder ohne ungünstige Wirkung keine Versagung. -/
theorem bkuvg_99_hinweis :
    versagung (.z 1) true ja true = .kann ∧ versagung (.z 1) true ja false = .ausgeschlossen ∧ versagung (.z 1) true nein true = .ausgeschlossen ∧
    versagung (.z 1) false ja true = .ausgeschlossen ∧ versagung (.z 1) true offen true = .offen ∧ versagung (.z 25) true ja true = .offen ∧
    unterstuetzung (.z 1) true = .kann ∧ unterstuetzung (.z 1) false = .nichtErfasst ∧ unterstuetzung (.z 25) true = .offen ∧
    vorbeugung (.z 1) true = .kann ∧ vorbeugung (.z 1) false = .nichtErfasst ∧ vorbeugung (.z 25) true = .offen := by decide

/-! ## Rehabilitation (§§ 99a bis 99d) -/

/-- Arten beruflicher Maßnahmen (§ 99a Abs 2). -/
inductive BeruflicheMassnahme where
  /-- Wiedergewinnung oder Erhaltung der Erwerbsfähigkeit. -/
  | erwerbsfaehigkeit
  /-- Vermittlung von Kenntnissen für eine andere gleichwertige Verwendung beim selben Dienstgeber. -/
  | neueVerwendung
  deriving DecidableEq, Repr

/-- § 99a Abs 2: Gehört die Maßnahme zu den beruflichen Maßnahmen? Neue Kenntnisse nur, wenn die Person durch Dienstunfall oder Berufskrankheit in der Versehung ihres Dienstpostens
    wesentlich beeinträchtigt ist (`beeintraechtigt`).
    @key p99a/abs2 -/
def gehoertZuBeruflichen : BeruflicheMassnahme → Wertung → Wertung
  | .erwerbsfaehigkeit, _ => ja
  | .neueVerwendung, b => b

/-- § 99a Abs 3: Bezugsberuf. -/
inductive Bezugsberuf where
  /-- Der Beruf vor Erlangung der Funktion. -/
  | vorDerFunktion
  /-- Die Verwendung im Dienstverhältnis. -/
  | verwendung
  deriving DecidableEq, Repr

/-- § 99a Abs 3: Bei den Personen nach § 1 Abs 1 Z 6, 8 bis 11, 13 und 15 beziehen sich die beruflichen Maßnahmen auf den Beruf vor der Funktion.
    @key p99a/abs3 -/
def bezugsberuf (nr : Nr) : Option Bezugsberuf :=
  if regime nr ≠ .dieses then none
  else if [.z 6, .z 8, .z 9, .z 10, .z 11, .z 13, .z 15].contains nr then some .vorDerFunktion else some .verwendung

/-- Befund: Bei den Funktionen der Z 6, 8 bis 11, 13 und 15 zählt der frühere Beruf, bei Z 7, 12, 14 und 1 nicht. -/
theorem bkuvg_99a_beruf :
    bezugsberuf (.z 6) = some .vorDerFunktion ∧ bezugsberuf (.z 8) = some .vorDerFunktion ∧ bezugsberuf (.z 9) = some .vorDerFunktion ∧
    bezugsberuf (.z 10) = some .vorDerFunktion ∧ bezugsberuf (.z 11) = some .vorDerFunktion ∧ bezugsberuf (.z 13) = some .vorDerFunktion ∧
    bezugsberuf (.z 15) = some .vorDerFunktion ∧ bezugsberuf (.z 7) = some .verwendung ∧ bezugsberuf (.z 12) = some .verwendung ∧
    bezugsberuf (.z 1) = some .verwendung ∧ bezugsberuf (.z 25) = none := by decide

/-- § 99a Abs 4: Beitrag zu den Unterhaltskosten während einer beruflichen Ausbildung, soweit die bisherige Lebensführung nicht aus anderem Einkommen gedeckt werden kann („kann“).
    @key p99a/abs4 -/
def unterhaltsbeitrag (inAusbildung : Bool) (nichtDeckbar : Wertung) : Stand :=
  AustrianLawLean.ASVG.RehabilitationUnfall198.unterhaltsbeitrag inAusbildung nichtDeckbar

/-- § 99b Abs 1 Satz 1: Die Anstalt kann berufliche Maßnahmen dem Arbeitsmarktservice übertragen.
    @key p99b/abs1/satz1 -/
def uebertragungAms (berufliche : Bool) : Stand := if berufliche then .kann else .nichtErfasst

/-- § 99c Abs 2: Zuschüsse und Darlehen (Ermessen), wie `ASVG.RehabilitationUnfall198.sozialeMassnahme`: Z 1 Wohnung; Z 2 nur bei unzumutbaren öffentlichen Verkehrsmitteln, lit a Lenkerbefugnis (nur
    Zuschuss), lit b Personenkraftwagen. Maßgeblich ist der Tag `stichtag` (ab 1. Jänner 2004 gerechnet).
    @key p99c/abs2/satz1 @key p99c/abs2/z1 @key p99c/abs2/z2/satz1 @key p99c/abs2/z2/lita @key p99c/abs2/z2/litb -/
def sozialeMassnahme (stichtag : Datum) (m : AustrianLawLean.ASVG.RehabilitationUnfall198.Massnahme) (darlehen : Bool) (oeffiUnzumutbar : Wertung) : Stand :=
  AustrianLawLean.ASVG.RehabilitationUnfall198.sozialeMassnahme stichtag m darlehen oeffiUnzumutbar

/-- § 99c Abs 3: Versehrtensport in Gruppen und unter ärztlicher Betreuung kann gefördert werden.
    @key p99c/abs3 -/
def versehrtensport (inGruppen aerztlichBetreut : Bool) : Stand := if inGruppen && aerztlichBetreut then .kann else .nichtErfasst

/-- § 99d Satz 1: Die Einleitung von Maßnahmen der Rehabilitation braucht die Zustimmung.
    @key p99d/t1/satz1 -/
def einleitung (stichtag : Datum) (zustimmung : Bool) : Stand := AustrianLawLean.ASVG.RehabilitationUnfall198.einleitung stichtag zustimmung

/-- Befund: Berufliche und soziale Maßnahmen sind Ermessen und brauchen Zustimmung. -/
theorem bkuvg_99b_bis_99d :
    uebertragungAms true = .kann ∧ uebertragungAms false = .nichtErfasst ∧ versehrtensport true true = .kann ∧
    versehrtensport true false = .nichtErfasst ∧ versehrtensport false true = .nichtErfasst ∧
    einleitung ⟨2027, 1, 1⟩ false = .ausgeschlossen ∧ einleitung ⟨2027, 1, 1⟩ true = .nichtErfasst ∧
    unterhaltsbeitrag true ja = .kann ∧ unterhaltsbeitrag false ja = .nichtErfasst ∧ unterhaltsbeitrag true nein = .ausgeschlossen ∧
    sozialeMassnahme ⟨2027, 1, 1⟩ .wohnung true offen = .kann ∧ sozialeMassnahme ⟨2027, 1, 1⟩ .lenkerbefugnis false ja = .kann ∧
    gehoertZuBeruflichen .neueVerwendung ja = ja ∧ gehoertZuBeruflichen .neueVerwendung nein = nein ∧ gehoertZuBeruflichen .erwerbsfaehigkeit nein = ja := by decide

/-! ## Hilfsmittel (§ 100) -/

/-- § 100 Abs 1: Anspruch auf Körperersatzstücke, orthopädische Behelfe und Hilfsmittel, die den Erfolg der Heilbehandlung sichern oder die Folgen erleichtern.
    @key p100/abs1/satz1 -/
def hilfsmittel (nr : Nr) (sichertErfolg erleichtert : Wertung) : Wertung :=
  UvAllgemein.fuerDiesesGesetz nr (AustrianLawLean.ASVG.RehabilitationUnfall198.versorgungErforderlich sichertErfolg erleichtert)

/-- § 100 Abs 2: Wird bei einem Dienstunfall ein Hilfsmittel schadhaft oder geht verloren, trägt die Anstalt die Kosten.
    @key p100/abs2 -/
def schadenBeiUnfall (beiDienstunfall : Bool) : Stand := AustrianLawLean.ASVG.RehabilitationUnfall198.schadenBeiUnfall beiDienstunfall

/-- § 100 Abs 3: Ersatz oder Erneuerung schadhafter, unbrauchbarer oder verlorener Hilfsmittel; vor Ablauf der Gebrauchsdauer nur, wenn glaubhaft kein Verschulden trifft.
    @key p100/abs3/satz1 @key p100/abs3/satz2 -/
def erneuerung (vorAblaufGebrauchsdauer : Bool) (keinVerschulden : Wertung) : Stand :=
  AustrianLawLean.ASVG.RehabilitationUnfall198.erneuerung vorAblaufGebrauchsdauer keinVerschulden

/-- § 100 Abs 4: Selbst beschafft: Ersatz in dem Betrag, den die Anstalt hätte aufwenden müssen, wenn die Beschaffung erforderlich und zweckmäßig war (Cent; `none`, wenn die Wertung offen oder die
    Kosten unter diesem Betrag liegen).
    @key p100/abs4 -/
def ersatzSelbstbeschafft (noetigUndZweckmaessig : Wertung) (kosten anstalt : Nat) : Option Nat :=
  AustrianLawLean.ASVG.RehabilitationUnfall198.ersatzSelbstbeschafft noetigUndZweckmaessig kosten anstalt

/-- Befund: Ohne Verschulden auch vor Ablauf der Gebrauchsdauer Ersatz, mit Verschulden erst danach. -/
theorem bkuvg_100_verschulden :
    erneuerung true ja = .pflicht ∧ erneuerung true nein = .ausgeschlossen ∧ erneuerung true offen = .offen ∧ erneuerung false nein = .pflicht ∧
    schadenBeiUnfall true = .pflicht ∧ schadenBeiUnfall false = .nichtErfasst ∧
    hilfsmittel (.z 1) ja nein = ja ∧ hilfsmittel (.z 1) nein ja = ja ∧ hilfsmittel (.z 1) nein nein = nein ∧ hilfsmittel (.z 25) ja ja = offen ∧
    ersatzSelbstbeschafft ja 10000 8000 = some 8000 ∧ ersatzSelbstbeschafft ja 5000 8000 = none ∧ ersatzSelbstbeschafft nein 10000 8000 = some 0 := by decide

end AustrianLawLean.BKUVG.UvHeilbehandlung
