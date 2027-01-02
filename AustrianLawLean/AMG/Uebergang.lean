import AustrianLawLean.AMG.Generika
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittel: Verhältnis zu anderen Gesetzen und fortwirkendes Übergangsrecht (§§ 86 bis 97 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 86 (`NOR40256856`), § 87 (`NOR40100869`), § 89 (`NOR40107467`), § 94 (`NOR12133267`),
§ 94c (`NOR40256858`), § 94f (`NOR40114387`).

Gerechnet wird nur, was heute noch eine Rechtsfolge haben kann. Die Krisenregeln stehen in `AMG.Krise`, die Bevorratung in `AMG.Bevorratung`, §§ 94h bis 94j in den Modulen der Pharmakovigilanz, Betriebe und
klinischen Prüfung.

Zitate:
* **§ 86 Abs 4:** „Durch dieses Bundesgesetz werden nicht berührt:“ (es folgen zwanzig Gesetze, etwa das Apothekengesetz, das Rezeptpflichtgesetz und das Suchtmittelgesetz).
* **§ 89 Abs 5:** Medizinprodukte nach der Richtlinie 93/42/EWG mit CE-Kennzeichnung „unterliegen nicht der Zulassung gemäß § 7.“
* **§ 94c Abs 15:** Vor der Novelle 2005 registrierte homöopathische Arzneispezialitäten „dürfen, sofern § 3 dem nicht entgegen steht, weiterhin in Verkehr gebracht werden.“
* **§ 94f Abs 1:** früher nach § 9d zugelassene apothekeneigene Arzneispezialitäten „gelten als registrierte apothekeneigene Arzneispezialitäten gemäß § 11a“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit „AMG §N“ und „AMG 1983 §N“ bei Justiz, VwGH und VfGH, nur in den Rechtssätzen (nicht in den Entscheidungstexten). Keine Treffer für §§ 86, 87, 90, 92, 93, 94, 94c, 95, 96 und 97; ebenso keine für §§ 89a, 94b und 94f bis 94l. Zu § 94a gibt es einen Rechtssatz, unten.

* RS0118235 (OGH, 4 Ob 202/03i): § 89 betrifft jene homöopathischen Arzneispezialitäten, die vor dem 1. Jänner 1984 im Verkehr und nicht zulassungspflichtig waren und durch das AMG zulassungspflichtig wurden (Datum so im Rechtssatz; das RIS führt das Gesetz ab 1. April 1984).
* RS0118236 (OGH, 4 Ob 202/03i, 2003): Die damaligen §§ 19a und 94a betrafen die laufende Kontrolle bereits zugelassener oder als zugelassen geltender Arzneimittel.
* RS0118237 (OGH, 4 Ob 202/03i): Die unterschiedliche Behandlung der vor Inkrafttreten zulässig in Verkehr gebrachten Arzneimittel ist sachlich gerechtfertigt.
* VwGH 29.2.2012, 2011/10/0137 (ECLI:AT:VWGH:2012:2011100137.X02): Über einen 1976 gestellten, später wiederholten Antrag war nach dem AMG 1983 zu entscheiden (§ 91 Abs 1).
* VwGH 17.2.1989, 88/18/0294 (ECLI:AT:VWGH:1989:1988180294.X03): Die Novelle BGBl 1988/748 hat offenen Anträgen nach § 88 Abs 3 die Sachentscheidung entzogen.

Nur die Rechtssätze wurden gelesen; die Fristen des § 89 sind abgelaufen und werden nicht gerechnet.

## Spannungen

### § 89 Abs 5 nennt die Richtlinie 93/42/EWG

**Art:** Wortlaut

**Wortlaut:** „Produkte, die nach der Richtlinie 93/42/EWG als Medizinprodukte einzustufen sind“; die Richtlinie ist durch die Verordnung (EU) 2017/745 ersetzt (§ 86 Abs 4 Z 14 nennt das Medizinproduktegesetz
2021). Die CE-Kennzeichnung verlangt Abs 5 „im Sinne der Richtlinie 92/43/EWG“; diese Nummer weicht von der vorher genannten ab, wohl ein Redaktionsversehen (Ziffern vertauscht). **Rechtsprechung:** keine gelesen. **Modell:** Liest beide Nummern als 93/42/EWG; für Produkte, die nur nach der neuen Verordnung Medizinprodukte sind, ist offen.

## Annahmen

* **§ 94c Abs 13a:** „vor dem Ablauf des 30. Oktober 2005“ erfasst Anträge bis einschließlich dieses Tages; die Abgrenzung ist die des § 10 Abs 12 (`AMG.Generika.neuesRecht`).
* **§ 94:** Ob die Meldung binnen sechs Monaten nach dem Inkrafttreten (1. April 1984) erfolgt ist, wird eingegeben.

## Nicht modelliert

* @nicht-modelliert p86/abs1: Außerkrafttreten der Spezialitätenordnung und von Teilen der Gewerbeordnung 1973 (vollzogen 1984).
* @nicht-modelliert p86/abs2: Außerkrafttreten alter Abgrenzungsverordnungen mit der Verordnung nach § 59 Abs 3.
* @nicht-modelliert p86/abs3: Außerkrafttreten der Apothekenbetriebsordnung 1934 mit der Verordnung nach § 62a Abs 1.
* @nicht-modelliert p88: Fortgeltung und Nachbearbeitung der 1984 nach der Spezialitätenordnung zugelassenen Spezialitäten; die Anträge endeten 1987, der Bestand richtet sich nach späteren Verlängerungs- und Meldevorschriften (§ 94c).
* @nicht-modelliert p89/abs1: fiktive Zulassung ab 1984, deren Erlöschen Abs 2 zwischen 1990 und 1995 anordnete.
* @nicht-modelliert p89/abs2: Erlöschensfristen 1990 bis 1995; abgelaufen.
* @nicht-modelliert p89/abs3: Arzneimittel nach § 11a, Erlöschen 1991; abgelaufen.
* @nicht-modelliert p89/abs4: Erlöschen für Medizinprodukte 1998; abgelaufen.
* @nicht-modelliert p89/abs6: Gleichstellung fiktiv zugelassener homöopathischer Spezialitäten; deren Bestand richtet sich nach Abs 2 und § 94c.
* @nicht-modelliert p89a: Fiktion für Spezialitäten nach § 17b, erloschen 1996.
* @nicht-modelliert p90: Abverkauf in alter Form und Befreiung von §§ 7 bis 10 für die nach §§ 88, 89 fiktiv zugelassenen Spezialitäten; spätere Pflichten (§ 94c Abs 2, 5) gelten.
* @nicht-modelliert p91: 1984 anhängige Anträge.
* @nicht-modelliert p92: 1984 fortgeltende Betriebsbewilligungen; Antrag bis 30. Juni 1999, danach erledigt.
* @nicht-modelliert p93: Nachsicht für Laborleiter, Antrag binnen sechs Monaten nach 1984.
* @nicht-modelliert p94a: Übergang zu den Novellen 1994 und 1996 (Angleichung bis zur Vorlage nach § 19a, Abgabe nach § 1 Abs 3 Z 7 bis 31. Dezember 2013); abgelaufen.
* @nicht-modelliert p94b: dynamische Verweisung auf andere Bundesgesetze.
* @nicht-modelliert p94c/abs1: Abverkauf bis 31. Dezember 2008; abgelaufen.
* @nicht-modelliert p94c/abs2-5: Anpassungsfristen bis 1. Jänner 2011 für Informationen, Formate und Kennzeichnung; abgelaufen, heute gelten die §§ 15 bis 17 selbst.
* @nicht-modelliert p94c/abs6-7: Abgabe und Meldung für die 2006 im Verkehr befindlichen Packungen.
* @nicht-modelliert p94c/abs7a: am 2. Jänner 2006 anhängige Anträge.
* @nicht-modelliert p94c/abs8-12: Erlöschens-, Vorlage- und Meldefristen bis 2012 sowie das Aufrechtbleiben apothekeneigener Zulassungen (Abs 9, durch § 94f Abs 1 überholt); abgelaufen. Auch Abs 12 (Vorlage für registrierte homöopathische Arzneispezialitäten nach einem Vielfachen von fünf Jahren, frühestens 30. Juni 2012) war für die damaligen Registrierungen spätestens 2017 fällig; für spätere gilt § 20 selbst.
* @nicht-modelliert p94c/abs13: Meldung bis 31. Dezember 2008; abgelaufen.
* @nicht-modelliert p94c/abs14: Werbematerial und Informationsbeauftragter bis 2007; abgelaufen.
* @nicht-modelliert p94f/abs2-4: 2009 anhängige Anträge und Anpassungsfristen bis 31. Dezember 2014; abgelaufen.
* @nicht-modelliert p94g: Anpassung der Gebrauchsinformation bis 31. Dezember 2010; abgelaufen.
* @nicht-modelliert p95/abs1-5: Inkrafttreten; die Geltung der gerechneten Stellen steht in den jeweiligen Modulen.
* @nicht-modelliert p95/abs5a: Inkrafttreten.
* @nicht-modelliert p95/abs6: Inkrafttreten (2002).
* @nicht-modelliert p95/abs1/satz1: Inkrafttreten (2004); im RIS als eigener Absatz geführt.
* @nicht-modelliert p95/abs6b: Inkrafttreten (2004).
* @nicht-modelliert p95/abs7-8: Inkrafttreten.
* @nicht-modelliert p95/abs8a: Inkrafttreten (2006).
* @nicht-modelliert p95/abs8b: anhängige Verfahren 2005.
* @nicht-modelliert p95/abs8c: Inkrafttreten (2006).
* @nicht-modelliert p95/abs8d: Außerkrafttreten zweier Verordnungen (2006).
* @nicht-modelliert p95/abs8e: Inkrafttreten (2008).
* @nicht-modelliert p95/abs8f: Inkrafttreten (2008/2006).
* @nicht-modelliert p95/abs9-21: Verordnungs- und Antragsvorwirkung 1983 und Inkrafttreten späterer Novellen; in den Modulen der betroffenen Stellen berücksichtigt.
* @nicht-modelliert p95/abs22: Inkrafttreten der Novellen 2023; in den Modulen berücksichtigt.
* @nicht-modelliert p95/abs24: Inkrafttreten (§ 25a, § 62) und Rücknahme von Änderungen des TAMG-Gesetzes; in den Modulen berücksichtigt.
* @nicht-modelliert p95a: Gleichbehandlung der Geschlechter in Bezeichnungen.
* @nicht-modelliert p96: Vollziehungsklausel.
* @nicht-modelliert p97: Liste der umgesetzten Richtlinien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86 bis 97 AMG: andere Gesetze bleiben unberührt, Gutachterstellen, Medizinprodukte, alte Homöopathie- und Apothekenzulassungen, Pharmareferenten von 1984 | `amg_andere_gesetze_unberuehrt`, `amg_alt_registriert_nur_wenn_unbedenklich`

namespace AustrianLawLean.AMG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- Die Gesetze des § 86 Abs 4 (`andere`: nicht genannt). -/
inductive Gesetz where
  | apothekengesetz
  | arzneibuchgesetz
  | rezeptpflichtgesetz
  | suchtmittelgesetz
  | strahlenschutzgesetz
  | arzneiwareneinfuhrgesetz
  | futtermittelgesetz
  | preisgesetz
  | tierversuchsgesetz
  | tierseuchengesetz
  | uwg
  | markenschutzgesetz
  | musterschutzgesetz
  | medizinproduktegesetz
  | chemikaliengesetz
  | aerztegesetz
  | hebammengesetz
  | psychoaktiveSubstanzenGesetz
  | biozidproduktegesetz
  | tierarzneimittelgesetz
  | andere
  deriving DecidableEq, Repr

/-- § 86 Abs 4: Bleibt dieses Gesetz durch das AMG unberührt? Für nicht genannte Gesetze sagt der Absatz nichts.
    * @key p86/abs4/satz1
    * @key p86/abs4/z1
    * @key p86/abs4/z2
    * @key p86/abs4/z3
    * @key p86/abs4/z4
    * @key p86/abs4/z5
    * @key p86/abs4/z6
    * @key p86/abs4/z7
    * @key p86/abs4/z8
    * @key p86/abs4/z9
    * @key p86/abs4/z10
    * @key p86/abs4/z11
    * @key p86/abs4/z12
    * @key p86/abs4/z13
    * @key p86/abs4/z14
    * @key p86/abs4/z15
    * @key p86/abs4/z16
    * @key p86/abs4/z17
    * @key p86/abs4/z18
    * @key p86/abs4/z19
    * @key p86/abs4/z20 -/
def unberuehrt (g : Gesetz) : Wertung := if g = .andere then .offen else .ja

/-- Wer Untersuchungen und Begutachtungen nach dem AMG vornimmt. -/
inductive Gutachter where
  | ages
  /-- Vom Bundesamt oder vom Ministerium beauftragter Sachverständiger. -/
  | beauftragterSachverstaendiger
  | nichtBeauftragterDritter
  deriving DecidableEq, Repr

/-- § 87: Darf diese Stelle die Untersuchung vornehmen?
    * @key p87/t1 -/
def untersuchungDurch : Gutachter → Bool
  | .ages | .beauftragterSachverstaendiger => true
  | .nichtBeauftragterDritter => false

/-- § 89 Abs 5: Ist ein Medizinprodukt mit CE-Kennzeichnung von der Zulassung nach § 7 ausgenommen?
    * @key p89/abs5 -/
def medizinproduktOhneZulassung (nachRichtlinie9342Medizinprodukt ceKennzeichnung : Bool) : Wertung :=
  if nachRichtlinie9342Medizinprodukt && ceKennzeichnung then .ja else .offen

/-- § 94: Darf ein Pharmareferent ohne die Voraussetzungen des § 72 Abs 1 weiter tätig sein? Wer im letzten Jahr vor dem Inkrafttreten (1. April 1984) tätig war und die weitere Ausübung binnen sechs Monaten danach meldete.
    * @key p94/t1/satz1
    * @key p94/z1
    * @key p94/z2 -/
def altReferentDarfWeiter (imJahrVorInkrafttretenTaetig binnenSechsMonatenGemeldet : Bool) : Wertung :=
  if imJahrVorInkrafttretenTaetig && binnenSechsMonatenGemeldet then .ja else .offen

/-- § 94c Abs 13a: Gelten für ein Referenzarzneimittel die Schutzfristen des alten § 15a? Anträge vor Ablauf des 30. Oktober 2005.
    * @key p94c/abs13a -/
def altesSchutzrecht (antragReferenz : Datum) : Bool := !AMG.Generika.neuesRecht antragReferenz

/-- § 94c Abs 15: Darf eine vor der Novelle BGBl. I Nr. 153/2005 registrierte homöopathische Arzneispezialität weiter in Verkehr sein? `par3Entgegen`: § 3 (schädliche Wirkungen) steht entgegen.
    * @key p94c/abs15 -/
def altHomoeopathikumInVerkehr (vorNovelleRegistriert : Bool) (par3Entgegen : Wertung) : Wertung :=
  if vorNovelleRegistriert then Wertung.nicht par3Entgegen else .offen

/-- § 94f Abs 1: Gilt eine früher nach § 9d zugelassene apothekeneigene Arzneispezialität als registriert nach § 11a?
    * @key p94f/abs1 -/
def alsRegistriertApothekeneigen (vorNovelle2009NachParagraf9dZugelassen : Bool) : Wertung := if vorNovelle2009NachParagraf9dZugelassen then .ja else .offen

/-- Die zwanzig genannten Gesetze bleiben unberührt, andere sind offen. -/
theorem amg_andere_gesetze_unberuehrt (g : Gesetz) : g ≠ .andere → unberuehrt g = .ja := by
  intro h; cases g <;> simp_all [unberuehrt]

/-- Alte Homöopathie darf bleiben, wenn § 3 nicht entgegensteht. -/
theorem amg_alt_registriert_nur_wenn_unbedenklich :
    altHomoeopathikumInVerkehr true .nein = .ja ∧ altHomoeopathikumInVerkehr true .ja = .nein ∧ altHomoeopathikumInVerkehr true .offen = .offen ∧
    altHomoeopathikumInVerkehr false .nein = .offen := by decide

/-- Übrige Übergangsregeln. -/
theorem amg_uebergang_uebrige :
    unberuehrt .andere = .offen ∧ unberuehrt .rezeptpflichtgesetz = .ja ∧
    untersuchungDurch .ages = true ∧ untersuchungDurch .beauftragterSachverstaendiger = true ∧ untersuchungDurch .nichtBeauftragterDritter = false ∧
    medizinproduktOhneZulassung true true = .ja ∧ medizinproduktOhneZulassung true false = .offen ∧ medizinproduktOhneZulassung false true = .offen ∧
    altReferentDarfWeiter true true = .ja ∧ altReferentDarfWeiter true false = .offen ∧ altReferentDarfWeiter false true = .offen ∧
    altesSchutzrecht ⟨2005, 10, 30⟩ = true ∧ altesSchutzrecht ⟨2005, 10, 31⟩ = false ∧
    alsRegistriertApothekeneigen true = .ja ∧ alsRegistriertApothekeneigen false = .offen := by decide

end AustrianLawLean.AMG.Uebergang
