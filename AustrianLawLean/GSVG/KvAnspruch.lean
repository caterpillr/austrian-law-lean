import AustrianLawLean.ASVG.Angehoerige123
import AustrianLawLean.ASVG.Fortwirkend617
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# GSVG: Anspruch in der Krankenversicherung, Angehörige, Art der Leistung und Kostenanteil (§§ 82 bis 86)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 82 (`NOR40178460`),
§ 83 (`NOR40275046`), § 84 (`NOR12113567`), § 85 (`NOR40242791`), § 85a (`NOR40146864`), § 86 (`NOR40210900`).
Ergänzend gelesen: die Übergangsregeln § 314 Abs 3 und 4 (`NOR40080818`) und § 327 Abs 4 (`NOR40110441`); sie stehen im Modul
`GSVG.UebergangSpaet` und `GSVG.UebergangBeitrag` unter ‚Fassung‘.
BGBl. I Nr. 147/2026 ändert *§ 82 Abs 7* (in Kraft 1. Jänner 2027, anwendbar auf Versicherungsfälle der Mutterschaft ab
1. August 2027, § 430 GSVG), die übrigen Paragraphen nicht.

Zitate:
* **§ 82 Abs 5 GSVG:** „längstens jedoch durch 13 Wochen, wenn der Versicherungsfall vor dem Ende der Versicherung eingetreten
  ist“.
* **§ 82 Abs 6 GSVG:** „die Erkrankung innerhalb von sechs Wochen nach dem Ende der Anspruchsberechtigung eintritt“.
* **§ 83 Abs 1 GSVG:** „wenn sie weder nach der Vorschrift dieses Bundesgesetzes noch nach anderer gesetzlicher Vorschrift
  krankenversichert sind“.
* **§ 85 Abs 2 lit c GSVG:** „bis zur Höhe von 80 v. H. der dem Versicherten für die jeweilige Leistung erwachsenen Kosten“.
* **§ 86 Abs 1 GSVG:** „wobei der Kostenanteil 30% der dem Versicherungsträger erwachsenden Kosten nicht überschreiten darf“.
* **§ 86 Abs 5 GSVG:** „Der Versicherte hat keinen Kostenanteil zu bezahlen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Satzung der SVS

Die Höhe des Kostenanteils und die Geldleistungsberechtigung stehen in der Satzung: SVS-Satzung 2027 (AVSV Nr. 83/2026, in Kraft
1. Jänner 2027) und SVS-Satzung 2024 (AVSV Nr. 81/2023 mit Änderungen, bis 31. Dezember 2026), §§ 27 bis 30; die §§ 28
bis 30 stimmen in beiden Fassungen überein. § 28 Abs 1: ‚mit 20 Prozent der der SVS erwachsenden Kosten festgesetzt‘; § 30
Abs 1: ‚Versicherte, deren Kostenanteile fünf Prozent ihres Jahreseinkommens (Kostenanteilsobergrenze) erreichen, sind von
über diese Grenze hinausgehenden Kostenanteilen befreit.‘ § 27 Abs 1 Z 1: Geldleistung für Arzt und Zahn, wenn das Einkommen
‚das Zwölffache der Höchstbeitragsgrundlage (§ 48 GSVG) erreicht bzw. übersteigt‘.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (VwGH): `GSVG § 86` 7 Treffer, alle gelesen; `§ 82`, `§ 83` je 0 Treffer in den Rechtssätzen;
`§ 85` 7 Treffer, nicht gelesen. Justiz, VfGH, BVwG nicht abgefragt.

* VwGH 4. 7. 1995, 94/08/0051 (`ECLI:AT:VWGH:1995:1994080051.X03`): § 86 Abs 6 enthält »eine taxative Aufzählung der Fälle, in
  denen der Versicherungsträger von der Einhebung des Kostenanteiles« absehen kann.
* VwGH 17. 10. 2012, 2010/08/0158 (`ECLI:AT:VWGH:2012:2010080158.X05`): Zur »besonderen sozialen Schutzbedürftigkeit« (§ 86
  Abs 6 lit d) ist es nicht rechtswidrig, auf eine Lage abzustellen, die jener eines Ausgleichszulagenbeziehers »zumindest
  vergleichbar ist«.
* VwGH 17. 11. 2004, 2003/08/0041 (`ECLI:AT:VWGH:2004:2003080041.X02`): Unveröffentlichte Befreiungsrichtlinien des Vorstands
  sind nur eine Ermessensleitlinie.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Lesart zu § 82 Abs 6:** Der Wortlaut sagt nicht, ab wann die 13 Wochen laufen. Bis 13 Wochen nach dem Ende der
Anspruchsberechtigung ist die Antwort `.ja`, darüber bis 13 Wochen nach Eintritt der Erkrankung `.offen`.

**Lesart zu § 82 Abs 5:** „durch 13 Wochen“ zählt ab dem Ende der Versicherung; der letzte Tag ist der 91. Tag danach.

## Rechtsprechung zu § 327 Abs 4

VwGH **Ra 2020/08/0178** (`ECLI:AT:VWGH:2021:RA2020080178.L01`, Rechtssatz, abgefragt am 31. Dezember 2026; entschieden zum
B-KUVG, der VwGH nennt § 327 Abs 4 GSVG als Parallele): Die Ausnahme für Angehörige vom 31. Juli 2009 gilt nur, solange sich der
maßgebliche Sachverhalt nicht ändert; sie endet, soweit später eine Erwerbstätigkeit im Ausland aufgenommen oder aufgrund einer
solchen eine Pension bezogen wird. Für das GSVG eine **Analogie**.

**Unionsrecht:** Ob die VO (EG) 883/2004 den Vorbehalt des gewöhnlichen Aufenthalts im Inland (§ 83 Abs 1 Z 1) für
Angehörige in einem anderen Mitgliedstaat überlagert, ist nicht geprüft; die Verordnung wurde nicht gelesen.

## Befunde

* **Selbstbehalt 20 Prozent, bei Kindern keiner (`kostenanteil_beispiele`).**
* **Nach dem Ende der Versicherung höchstens 13 Wochen weiter geschützt (`nachversicherung_grenzen`).**
* **Kinder bis 18, in Ausbildung bis 27 mitversichert (`angehoerige_kinder`).**

**Mutationsprüfung:** In `auslandsausschluss` sind zwei Änderungen am zweiten Aufruf (ohne Bestandsschutz) gleichwertig, weil
das Argument zum Bestand dort nichts bewirkt und die allgemeine Regel die beiden Organisationsmerkmale gleich behandelt.

**Annahmen:** (1) Die Angehörigeneigenschaft nach § 83 Abs 4 Z 2 (erwerbsunfähig oder erwerbslos) rechnet ab der Vollendung des
18. Lebensjahres oder dem Ende der Ausbildung (`zeitpunkt`). (2) Geldbeträge in Cent, Bruchteile werden abgerundet.

## Nicht modelliert

@nicht-modelliert p82/abs3: Der Anspruch für Angehörige steht dem Versicherten zu, nicht dem Angehörigen; das Modell fragt nur, ob ein Anspruch besteht, nicht wer ihn geltend macht
@nicht-modelliert p85/abs1: Aufzählung der zwei Arten; die Folgen rechnen die Funktionen zu Abs 2 und 3
@nicht-modelliert p85/abs2a: Kein Kostenersatz für bestimmte Ärzte ohne Anerkennung nach der Richtlinie 2005/36/EG; Folge ist der Ausschluss des Ersatzes, die Anerkennung ist eine Berufszulassungsfrage
@nicht-modelliert p85/abs3/satz1: Begriffsbestimmung der Sachleistung, ohne eigene Rechtsfolge
@nicht-modelliert p85/abs3/s1/satz2: Die Feststellung der Beitragsgrundlage nach § 25 lässt den Anspruch auf Sach- oder Geldleistung unberührt; Folge ist, dass eine spätere Nachbemessung keine Leistung zurücknimmt
@nicht-modelliert p85/abs4/satz3: Ermächtigung der Satzung, Kostenersätze bei vertragslosem Zustand zu erhöhen; Höhe in der Satzung, nicht gelesen
@nicht-modelliert p85/abs4a: Kostenersatz für Protonen- oder Kohlenstoffionenbestrahlung, Höhe in der Satzung (§ 26); Folge ist nur ein Höchstbetrag
@nicht-modelliert p85a/abs1: Option auf Geldleistungen gegen Zusatzbeitrag, soweit die Satzung dies vorsieht; Höhe und Leistungen in der Satzung § 32, nicht berechnet
@nicht-modelliert p85a/abs1/s1/satz2: Festsetzung des Zusatzbeitrags durch die Satzung
@nicht-modelliert p85a/abs1/s1/satz3: Mehrfach Versicherte mit Option zahlen die vollen Beiträge abweichend von § 274 Abs 4; Beitragsfolge, nicht hier gerechnet
@nicht-modelliert p85a/abs2: Option von Geldleistungsberechtigten auf Sachleistungen; Beginn und Ende wie `optionEndeFruehestens`, Zulassung durch die Satzung
@nicht-modelliert p85a/abs3: Jahresbericht des Trägers an den Bundesminister
@nicht-modelliert p86/abs1/satz2: Kriterien, die die Satzung beim Festsetzen berücksichtigt; keine Folge im Einzelfall
@nicht-modelliert p86/abs1/z1: Kriterium für die Satzung
@nicht-modelliert p86/abs1/z2: Kriterium für die Satzung
@nicht-modelliert p86/abs1/z3: Kriterium für die Satzung
@nicht-modelliert p86/abs1/z4: Kriterium für die Satzung
@nicht-modelliert p86/abs2: Abzug des Kostenanteils vom Erstattungsbetrag rechnet `kostenersatzSachleistungNichtGenutzt`
@nicht-modelliert p86/abs3/satz3: Vorschreibung mit den Beiträgen, dann mit diesen fällig; Fälligkeit nach GSVG.Faelligkeit
@nicht-modelliert p86/abs3/satz4: Verweis auf §§ 37 bis 42 für die Einhebung; Eintreibung in GSVG.Eintreibung, Rückforderung in GSVG.Nachentrichtung
@nicht-modelliert p86/abs3/satz5: Zuzahlung an den Vertragszahnarzt statt an den Träger; Empfänger, keine Höhe
@nicht-modelliert p86/abs4: Einbringung im Verwaltungsweg, Verfahrensregel

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Siehe Bericht.
-/

-- Modultabelle: §§ 82 bis 86 GSVG, SVS-Satzung §§ 27 bis 30, VwGH 94/08/0051, 2010/08/0158, 2003/08/0041 | `kostenanteil_beispiele`, `nachversicherung_grenzen`, `angehoerige_kinder`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.KvAnspruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## § 82: Anspruchsberechtigung -/

/-- Art der Versicherung. -/
inductive Versicherung where
  /-- Pflichtversichert (§ 2, § 3 Abs 1 und 2, § 14b). -/
  | pflicht
  /-- Weiterversichert (§ 8). -/
  | weiter
  /-- Selbstversichert (§ 14a). -/
  | selbst
  deriving DecidableEq, Repr

/-- Art des Versicherungsfalls oder der Leistung. -/
inductive Fall where
  | krankheit
  | mutterschaft
  /-- Chirurgische und konservierende Zahnbehandlung. -/
  | zahn
  /-- Arbeitsunfähigkeit infolge Krankheit (Anspruch nach § 104a). -/
  | arbeitsunfaehigkeit
  /-- Jede andere Leistung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 82 Abs 1 und 4: Besteht am Tag `tag` Anspruch aus der laufenden Versicherung? Er entsteht mit dem Beginn der Versicherung
    (vorbehaltlich § 58, `ruhtNach58`) und erlischt mit ihrem Ende (`ende` ist der letzte Versicherungstag).
    @key p82/abs1
    @key p82/abs4 -/
def ausVersicherung (beginn : Datum) (ende : Option Datum) (ruhtNach58 : Wertung) (tag : Datum) : Wertung :=
  if tag.lt beginn then .nein
  else match ende with
    | some e => if e.lt tag then .nein else nicht ruhtNach58
    | none => nicht ruhtNach58

/-- § 82 Abs 2: Besteht Rechtsanspruch, obwohl der Fall beim Entstehen der Anspruchsberechtigung schon eingetreten war? Bei
    Krankheit ja; bei Mutterschaft, wenn gegen keinen anderen gesetzlichen Krankenversicherungsträger ein Anspruch besteht.
    Für anderes sagt der Absatz nichts.
    @key p82/abs2/satz1
    @key p82/abs2/satz2 -/
def vorbestehend (fall : Fall) (anspruchBeiAnderem : Wertung) : Wertung :=
  match fall with
  | .krankheit => .ja
  | .mutterschaft => nicht anspruchBeiAnderem
  | _ => .offen

/-- § 82 Abs 5: Über das Ende hinaus (höchstens 13 Wochen, Fall vor dem Ende, keine andere gesetzliche Versicherung oder
    Krankenfürsorge) haben Pflichtversicherte, ihre mitversicherten und angehörigen Personen Anspruch aus Krankheit,
    Mutterschaft, chirurgischer und konservierender Zahnbehandlung, nach Satz 2 auch auf die Unterstützungsleistung nach
    § 104a. `ende` ist der letzte Versicherungstag, `fallTag` der Eintritt des Versicherungsfalls.
    @key p82/abs5/satz1
    @key p82/abs5/satz2 -/
def nachDemEnde (art : Versicherung) (fall : Fall) (anderweitig : Wertung) (ende fallTag tag : Datum) : Wertung :=
  if art = .pflicht ∧ fall ≠ .sonstige ∧ fallTag.le ende then
    if tag.le (ende.plusTage 91) then nicht anderweitig else .nein
  else .nein

/-- § 82 Abs 6: Daneben Leistungen aus Krankheit und chirurgischer oder konservierender Zahnbehandlung, wenn
    Versicherungsschutz aus Pflichtversicherung oder als Angehörige bestand, die Erkrankung innerhalb von sechs Wochen nach dem
    Ende der Anspruchsberechtigung eintritt und kein anderer Anspruch besteht; höchstens 13 Wochen (Beginn offen).
    @key p82/abs6 -/
def erkrankungNachEnde (fall : Fall) (schutzAusPflichtOderAngehoerig anderweitig : Wertung) (ende erkrankung tag : Datum) :
    Wertung :=
  if (fall = .krankheit ∨ fall = .zahn) ∧ ende.lt erkrankung ∧ erkrankung.le (ende.plusTage 42) ∧ erkrankung.le tag then
    let zeit : Wertung := if tag.le (ende.plusTage 91) then .ja else if tag.le (erkrankung.plusTage 91) then .offen else .nein
    alle [schutzAusPflichtOderAngehoerig, nicht anderweitig, zeit]
  else .nein

/-- § 82 Abs 7 Satz 1 und 3: Endet die Pflichtversicherung durch eine frühestens ab Eintritt des Versicherungsfalls der
    Mutterschaft wirksame Ruhendmeldung oder Unterbrechungsanzeige (§ 4 Abs 1 Z 1 oder 10), bleibt der Anspruch auf
    Krankheit, Mutterschaft und Zahnbehandlung aufrecht, längstens bis zum Ende des Wochengeldbezugs.
    @key p82/abs7/satz1
    @key p82/abs7/satz3 -/
def nachRuhendmeldung (fall : Fall) (wirksamAbMutterschaftsfall : Wertung) (wochengeldEnde tag : Datum) : Wertung :=
  if (fall = .krankheit ∨ fall = .mutterschaft ∨ fall = .zahn) ∧ tag.le wochengeldEnde then wirksamAbMutterschaftsfall
  else .nein

/-- § 82 Abs 7 Satz 2 in beiden Fassungen: Wochengeld in diesem Fall nur mit Vorversicherung als Selbständige in der
    Krankenversicherung nach dem GSVG. Bis zu Versicherungsfällen der Mutterschaft vor dem 1. August 2027 mindestens sechs
    Monate vor dem Ende der Pflichtversicherung, ab dann (BGBl. I Nr. 147/2026) zumindest seit dem Beginn der 40. Woche vor dem
    voraussichtlichen Entbindungstag.
    @key p82/abs7/satz2 -/
def wochengeldVorversicherung (mutterschaftsfall : Datum) (sechsMonate seitVierzigsterWoche : Wertung) : Wertung :=
  if mutterschaftsfall.lt ⟨2027, 8, 1⟩ then sechsMonate else seitVierzigsterWoche

/-- Nachversicherung: am 91. Tag noch, am 92. nicht; nicht für Weiter- oder Selbstversicherte; die Erkrankung in der sechsten
    Woche zählt, am 43. Tag nicht; zwischen den beiden Zählungen der 13 Wochen offen; die Wochengeldregel wechselt am 1. August
    2027. -/
theorem nachversicherung_grenzen :
    nachDemEnde .pflicht .krankheit nein ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 4, 2⟩ = ja ∧
    nachDemEnde .pflicht .krankheit nein ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 4, 3⟩ = nein ∧
    nachDemEnde .pflicht .krankheit nein ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ ⟨2026, 2, 1⟩ = nein ∧
    nachDemEnde .weiter .krankheit nein ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 2, 1⟩ = nein ∧
    nachDemEnde .pflicht .sonstige nein ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 2, 1⟩ = nein ∧
    nachDemEnde .pflicht .arbeitsunfaehigkeit nein ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 2, 1⟩ = ja ∧
    nachDemEnde .pflicht .krankheit ja ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 2, 1⟩ = nein ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 12⟩ ⟨2026, 3, 1⟩ = ja ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 13⟩ ⟨2026, 3, 1⟩ = nein ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 4, 3⟩ = offen ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 5, 4⟩ = nein ∧
    erkrankungNachEnde .mutterschaft ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ = nein ∧
    erkrankungNachEnde .zahn nein nein ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ = nein ∧
    wochengeldVorversicherung ⟨2027, 7, 31⟩ ja nein = ja ∧ wochengeldVorversicherung ⟨2027, 8, 1⟩ ja nein = nein ∧
    nachRuhendmeldung .mutterschaft ja ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = ja ∧
    nachRuhendmeldung .mutterschaft ja ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = nein ∧
    nachRuhendmeldung .sonstige ja ⟨2027, 1, 1⟩ ⟨2026, 1, 1⟩ = nein := by decide +kernel

theorem anspruch_laufend :
    ausVersicherung ⟨2026, 3, 1⟩ none nein ⟨2026, 3, 1⟩ = ja ∧ ausVersicherung ⟨2026, 3, 1⟩ none nein ⟨2026, 2, 28⟩ = nein ∧
    ausVersicherung ⟨2026, 3, 1⟩ (some ⟨2026, 5, 31⟩) nein ⟨2026, 5, 31⟩ = ja ∧
    ausVersicherung ⟨2026, 3, 1⟩ (some ⟨2026, 5, 31⟩) nein ⟨2026, 6, 1⟩ = nein ∧
    ausVersicherung ⟨2026, 3, 1⟩ none ja ⟨2026, 4, 1⟩ = nein ∧
    vorbestehend .krankheit offen = ja ∧ vorbestehend .mutterschaft ja = nein ∧ vorbestehend .mutterschaft nein = ja ∧
    vorbestehend .zahn nein = offen := by decide +kernel

/-! ## § 83: Angehörige -/

/-- Art der angehörigen Person nach § 83 Abs 2, 8 und 8a. -/
inductive Person where
  | ehegatteOderPartner
  | kindOderWahlkind
  | stiefkindOderEnkel
  | pflegekind
  /-- Nicht verwandt, führt den Haushalt oder erzieht Kinder (Abs 8). -/
  | haushaltsfuehrend
  /-- Pflegt die versicherte Person mit Pflegegeld ab Stufe 3 (Abs 8a). -/
  | pflegend
  deriving DecidableEq, Repr

/-- § 83 Abs 1: Angehörige haben Anspruch nur mit gewöhnlichem Aufenthalt im Inland (bei Schul- oder Berufsausbildung im Ausland
    nach Abs 9 für Kinder und Enkel trotzdem) und ohne eigene Krankenversicherung oder Krankenfürsorge.
    @key p83/abs1/satz1
    @key p83/abs1/z1
    @key p83/abs1/z2 -/
def grundvoraussetzungen (art : Person) (inland ausbildungImAusland eigeneVersicherung krankenfuersorge : Wertung) : Wertung :=
  let kind := art = .kindOderWahlkind ∨ art = .stiefkindOderEnkel ∨ art = .pflegekind
  alle [oder inland (und (ofBool (decide kind)) ausbildungImAusland), nicht eigeneVersicherung, nicht krankenfuersorge]

/-- § 83 Abs 2: Ehegatten und eingetragene Partner sowie Kinder und Wahlkinder gelten ohne weiteres; Stiefkinder und Enkel mit
    ständiger Hausgemeinschaft; Pflegekinder bei unentgeltlicher Pflege oder behördlicher Bewilligung, nach Abs 10 auch
    Verwandte bis zum dritten Grad in Hausgemeinschaft, die gepflegt und erzogen werden.
    @key p83/abs2/satz1
    @key p83/abs2/z1
    @key p83/abs2/z2
    @key p83/abs2/z5
    @key p83/abs2/z6
    @key p83/abs10/satz1
    @key p83/abs10/z1
    @key p83/abs10/z2 -/
def imKreis (art : Person) (hausgemeinschaft unentgeltlichOderBewilligt verwandtBisDrittemGradImHaushalt : Wertung) : Wertung :=
  match art with
  | .ehegatteOderPartner | .kindOderWahlkind => .ja
  | .stiefkindOderEnkel => hausgemeinschaft
  | .pflegekind => oder unentgeltlichOderBewilligt verwandtBisDrittemGradImHaushalt
  | .haushaltsfuehrend | .pflegend => .offen

/-- § 83 Abs 2 Schlussteil: Die ständige Hausgemeinschaft besteht auch bei vorübergehender Abwesenheit, Ausbildung oder
    Heilbehandlung und bei Obsorge durch Dritte auf Veranlassung und überwiegend auf Kosten der versicherten Person oder auf
    Anordnung.
    @key p83/abs2/s1 -/
def hausgemeinschaft (lebtImHaushalt voruebergehendAusbildungHeilbehandlung obsorgeDritter : Wertung) : Wertung :=
  ASVG.Angehoerige123.hausgemeinschaft lebtImHaushalt voruebergehendAusbildungHeilbehandlung obsorgeDritter

/-- § 83 Abs 3 Satz 1 und 2: Stiefkind ist das leibliche Kind der Partnerin oder des Partners, das nicht von der versicherten
    Person abstammt; die Stiefkindschaft bleibt nach Auflösung der Ehe oder Partnerschaft.
    @key p83/abs3/satz1
    @key p83/abs3/satz2 -/
def stiefkind (leiblichesKindDesPartners abstammtVonVersicherter : Bool) : Bool :=
  ASVG.Angehoerige123.stiefkind leiblichesKindDesPartners abstammtVonVersicherter

/-- Die Lage eines Kindes oder Enkels ab der Vollendung des 18. Lebensjahres (§ 83 Abs 4 Z 1 bis 3). -/
structure NachAchtzehn where
  /-- In Schul- oder Berufsausbildung, die die Arbeitskraft überwiegend beansprucht. -/
  ausbildung : Wertung
  /-- Studium an einer Einrichtung nach § 3 Studienförderungsgesetz 1992. -/
  studienfoerderungseinrichtung : Wertung
  familienbeihilfe : Wertung
  /-- Ordentliches Studium ernsthaft und zielstrebig (§ 2 Abs 1 lit b FLAG). -/
  zielstrebig : Wertung
  /-- Erwerbsunfähig infolge Krankheit oder Gebrechen seit 18 oder seit dem Ende der Ausbildung. -/
  erwerbsunfaehig : Wertung
  /-- Erwerbslos seit 18 oder seit dem Ende der Ausbildung. -/
  erwerbslos : Wertung
  /-- Monate seit diesem Zeitpunkt. -/
  monateErwerbslos : Nat
  /-- Teilnahme an einem EU-Mobilitätsprogramm für junge Menschen. -/
  euProgramm : Wertung

/-- § 83 Abs 4: Kinder und Enkel gelten bis zur Vollendung des 18. Lebensjahres; danach in Ausbildung längstens bis 27 (an
    Einrichtungen nach § 3 Studienförderungsgesetz nur mit Familienbeihilfe oder zielstrebigem Studium), erwerbsunfähig
    unbefristet, erwerbslos längstens 24 Monate, im EU-Programm längstens bis 27. `alter` sind vollendete Jahre.
    @key p83/abs4/satz1
    @key p83/abs4/satz2
    @key p83/abs4/z1/satz1
    @key p83/abs4/z1/lita
    @key p83/abs4/z1/litb
    @key p83/abs4/z2/satz1
    @key p83/abs4/z2/lita
    @key p83/abs4/z2/litb
    @key p83/abs4/z3
    @key p83/abs4/s1 -/
def altersgrenze (alter : Nat) (n : NachAchtzehn) : Wertung :=
  if alter < 18 then .ja
  else
    oder (und (ofBool (decide (alter < 27))) (und n.ausbildung
        (oder (nicht n.studienfoerderungseinrichtung) (oder n.familienbeihilfe n.zielstrebig))))
      (oder n.erwerbsunfaehig
        (oder (und n.erwerbslos (ofBool (decide (n.monateErwerbslos < 24))))
          (und (ofBool (decide (alter < 27))) n.euProgramm)))

/-- § 83 Abs 9: Kinder und Enkel gelten innerhalb der Altersgrenzen des Abs 4 Z 1 auch dann, wenn sie im Ausland in Ausbildung
    sind (auch bei nur vorübergehendem Aufenthalt im Inland).
    @key p83/abs9 -/
def ausbildungImAuslandZaehlt (alter : Nat) (imAuslandInAusbildung : Wertung) : Wertung :=
  und (ofBool (decide (alter < 27))) imAuslandInAusbildung

/-- Abs 6: die Gründe, aus denen Partner und Haushalts- oder Pflegeangehörige nicht gelten. -/
inductive Ausschlussgrund where
  | berufsgruppeNach5Abs1
  | personNach4Abs2Z2
  | freiberufler
  | pensionNachFsvg1978
  | notarversorgung
  | versorgungsleistungKammer
  deriving DecidableEq, Repr

/-- § 83 Abs 6: Eine in Abs 2 Z 1, Abs 8 oder 8a genannte Person gilt nicht als Angehörige, wenn einer der Gründe zutrifft
    (nach lit f Satz 2 zählen die besonderen Pensionsleistungen nach §§ 20c bis 20e FSVG als Versorgungsleistungen).
    Für Kinder gilt der Absatz nicht.
    @key p83/abs6/satz1
    @key p83/abs6/lita
    @key p83/abs6/litb
    @key p83/abs6/litc
    @key p83/abs6/litd
    @key p83/abs6/lite
    @key p83/abs6/litf/satz1
    @key p83/abs6/litf/satz2 -/
def ausgeschlossenNachAbs6 (art : Person) (gruende : Ausschlussgrund → Wertung) : Wertung :=
  if art = .ehegatteOderPartner ∨ art = .haushaltsfuehrend ∨ art = .pflegend then
    oder (gruende .berufsgruppeNach5Abs1) (oder (gruende .personNach4Abs2Z2) (oder (gruende .freiberufler)
      (oder (gruende .pensionNachFsvg1978) (oder (gruende .notarversorgung) (gruende .versorgungsleistungKammer)))))
  else .nein

/-- § 83 Abs 7: Wer im Ausland eine Erwerbstätigkeit ausübt, die im Inland versicherungspflichtig wäre, oder daraus eine
    Pension bezieht (ebenso bei einer internationalen Organisation), gilt nicht als Angehörige. § 327 Abs 4: Wer am 31. Juli
    2009 Angehörige war (`bestand2009`), ist wegen eines Pensionsbezugs nicht ausgeschlossen, solange sich der maßgebliche
    Sachverhalt nicht ändert (`unveraendert`); Erwerbstätigkeit im Ausland schließt weiterhin aus (VwGH Ra 2020/08/0178).
    Ist die Änderung offen und entscheidet sie, ist das Ergebnis offen.
    @key p83/abs7, p327/abs4 -/
def auslandsausschluss (bestand2009 : Bool) (unveraendert erwerbAusland pensionAusland organisationBeschaeftigung
    organisationPension : Wertung) : Wertung :=
  let ja_ := ASVG.Fortwirkend617.auslandsausschluss645 bestand2009 true erwerbAusland pensionAusland organisationBeschaeftigung
    organisationPension
  let nein_ := ASVG.Fortwirkend617.auslandsausschluss645 bestand2009 false erwerbAusland pensionAusland organisationBeschaeftigung
    organisationPension
  match unveraendert with
  | .ja => ja_
  | .nein => nein_
  | .offen => if ja_ = nein_ then ja_ else .offen

/-- § 83 Abs 8: Nicht verwandte Person, seit mindestens zehn Monaten im Haushalt, die ein Kind erzieht oder unentgeltlich den
    Haushalt führt, wenn kein arbeitsfähiger Ehegatte oder Partner dort lebt; höchstens eine Person, die Eigenschaft bleibt,
    auch wenn sie es nicht mehr kann. § 314 Abs 3 und 4: Wer am 31. Juli 2006 nach Abs 8 Angehörige war, bleibt es, solange
    sich der maßgebliche Sachverhalt nicht ändert (unter 27 längstens bis Ende 2009); `bestand2006` ist das Ergebnis von
    `ASVG.Fortwirkend617.bleibtAngehoerig` (`none`: keine alte Berechtigung oder geänderter Sachverhalt).
    @key p314/abs3, p314/abs4
    @key p83/abs8/satz1
    @key p83/abs8/lita
    @key p83/abs8/litb
    @key p83/abs8/s1/satz1
    @key p83/abs8/s1/satz2
    @key p83/abs8/s1/satz3 -/
def haushaltsangehoerig (bestand2006 : Option Bool) (monate : Nat)
    (nichtVerwandt erziehtKindOderFuehrtHaushalt arbeitsfaehigerPartnerImHaushalt andereSchonAngehoerig
    warAngehoerigJetztVerhindert : Wertung) : Wertung :=
  if bestand2006 = some true then .ja
  else alle [oder warAngehoerigJetztVerhindert (alle [nichtVerwandt, ofBool (decide (10 ≤ monate)), erziehtKindOderFuehrtHaushalt]),
    nicht arbeitsfaehigerPartnerImHaushalt, nicht andereSchonAngehoerig]

/-- § 83 Abs 8a: Wer eine versicherte Person mit Pflegegeld mindestens Stufe 3 ganz überwiegend, nicht erwerbsmäßig, häuslich
    pflegt und zum Kreis gehört (Satz 2: Partner, Verwandte oder Verschwägerte in gerader Linie oder bis zum vierten Grad,
    Wahl-, Stief-, Pflegekinder und -eltern, Personen nach Abs 8).
    @key p83/abs8a/satz1
    @key p83/abs8a/satz2 -/
def pflegendeAngehoerige (verhaeltnisImKreis : Wertung) (stufe : Nat) (ganzUeberwiegend nichtErwerbsmaessig haeuslich : Wertung) :
    Wertung :=
  alle [verhaeltnisImKreis, ofBool (decide (3 ≤ stufe)), ganzUeberwiegend, nichtErwerbsmaessig, haeuslich]

/-- § 83 Abs 5: Bei mehrfacher Angehörigeneigenschaft wird die Leistung einmal gewährt, von dem Träger, bei dem sie zuerst in
    Anspruch genommen wird.
    @key p83/abs5/satz1
    @key p83/abs5/satz2 -/
def leistungspflichtig {α : Type} (inanspruchnahmen : List α) : Option α :=
  ASVG.Angehoerige123.leistungspflichtig inanspruchnahmen

/-- Kind: bis 18 ohne weiteres, in Ausbildung bis 27, arbeitslos 24 Monate, erwerbsunfähig immer. -/
theorem angehoerige_kinder :
    altersgrenze 17 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ = ja ∧
    altersgrenze 18 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ = nein ∧
    altersgrenze 26 ⟨ja, nein, nein, nein, nein, nein, 0, nein⟩ = ja ∧
    altersgrenze 27 ⟨ja, nein, nein, nein, nein, nein, 0, nein⟩ = nein ∧
    altersgrenze 20 ⟨ja, ja, nein, nein, nein, nein, 0, nein⟩ = nein ∧
    altersgrenze 20 ⟨ja, ja, ja, nein, nein, nein, 0, nein⟩ = ja ∧
    altersgrenze 20 ⟨ja, ja, nein, ja, nein, nein, 0, nein⟩ = ja ∧
    altersgrenze 60 ⟨nein, nein, nein, nein, ja, nein, 0, nein⟩ = ja ∧
    altersgrenze 20 ⟨nein, nein, nein, nein, nein, ja, 23, nein⟩ = ja ∧
    altersgrenze 20 ⟨nein, nein, nein, nein, nein, ja, 24, nein⟩ = nein ∧
    altersgrenze 26 ⟨nein, nein, nein, nein, nein, nein, 0, ja⟩ = ja ∧
    altersgrenze 27 ⟨nein, nein, nein, nein, nein, nein, 0, ja⟩ = nein ∧
    ausbildungImAuslandZaehlt 26 ja = ja ∧ ausbildungImAuslandZaehlt 27 ja = nein := by decide

theorem angehoerige_kreis_und_ausschluss :
    grundvoraussetzungen .ehegatteOderPartner ja nein nein nein = ja ∧
    grundvoraussetzungen .ehegatteOderPartner nein ja nein nein = nein ∧
    grundvoraussetzungen .kindOderWahlkind nein ja nein nein = ja ∧
    grundvoraussetzungen .stiefkindOderEnkel nein ja nein nein = ja ∧
    grundvoraussetzungen .pflegekind nein ja nein nein = ja ∧
    grundvoraussetzungen .haushaltsfuehrend nein ja nein nein = nein ∧
    grundvoraussetzungen .kindOderWahlkind ja nein ja nein = nein ∧
    grundvoraussetzungen .kindOderWahlkind ja nein nein ja = nein ∧
    imKreis .kindOderWahlkind nein nein nein = ja ∧ imKreis .stiefkindOderEnkel nein ja ja = nein ∧
    imKreis .pflegekind nein nein ja = ja ∧ imKreis .pflegekind ja nein nein = nein ∧ imKreis .pflegend ja ja ja = offen ∧
    ausgeschlossenNachAbs6 .ehegatteOderPartner (fun g => ofBool (g == .freiberufler)) = ja ∧
    ausgeschlossenNachAbs6 .kindOderWahlkind (fun _ => ja) = nein ∧
    ausgeschlossenNachAbs6 .pflegend (fun g => ofBool (g == .versorgungsleistungKammer)) = ja ∧
    ausgeschlossenNachAbs6 .haushaltsfuehrend (fun _ => nein) = nein ∧
    haushaltsangehoerig none 10 ja ja nein nein nein = ja ∧ haushaltsangehoerig none 9 ja ja nein nein nein = nein ∧
    haushaltsangehoerig none 10 ja ja ja nein nein = nein ∧ haushaltsangehoerig none 0 nein nein nein nein ja = ja ∧
    pflegendeAngehoerige ja 3 ja ja ja = ja ∧ pflegendeAngehoerige ja 2 ja ja ja = nein := by decide

/-! ## § 84: Sonderregel für Pensionisten -/

/-- § 84: Ist der Pensionist (§ 3 Abs 1 Z 1), eine mitversicherte oder angehörige Person in einer Versorgungsanstalt oder
    Anstalt der Sozialhilfe untergebracht, in der sie ärztliche Hilfe und Heilmittel erhält, besteht für sie während dieser Zeit
    kein Anspruch auf diese Leistungen; sonst trifft der Paragraph keine Aussage.
    @key p84/t1 -/
def pensionistInAnstalt (pensionistOderAngehoeriger untergebrachtMitAerztlicherHilfe : Wertung) : Wertung :=
  match und pensionistOderAngehoeriger untergebrachtMitAerztlicherHilfe with
  | .ja => .nein
  | _ => .offen

theorem pensionist_anstalt :
    pensionistInAnstalt ja ja = nein ∧ pensionistInAnstalt ja nein = offen ∧ pensionistInAnstalt nein ja = offen := by decide

/-! ## § 85: Sachleistung oder Geldleistung -/

/-- § 85 Abs 2 lit a: Geldleistung, wenn die Leistung nach dem Gesetz oder der Satzung in Geld zu gewähren ist. Daneben nach
    lit b (Sachleistung nicht in Anspruch genommen, nicht bei Anstaltspflege) und lit c (kein Sachleistungsanspruch).
    @key p85/abs2/satz1
    @key p85/abs2/lita -/
def geldleistung (inGeldVorgesehen sachleistungsanspruch sachleistungGenutzt anstaltspflege : Wertung) : Wertung :=
  oder inGeldVorgesehen (oder (nicht sachleistungsanspruch) (und (nicht sachleistungGenutzt) (nicht anstaltspflege)))

/-- § 85 Abs 2 lit b mit § 86 Abs 2: Nimmt die Person die Sachleistung nicht, bekommt sie höchstens den Betrag, den die
    Sachleistung den Träger gekostet hätte, abzüglich Kostenanteil (Cent; nicht unter null).
    @key p85/abs2/litb -/
def kostenersatzSachleistungNichtGenutzt (sachleistungskosten kostenanteil : Nat) : Nat := sachleistungskosten - kostenanteil

/-- § 85 Abs 2 lit b und c, Heilmittel: 80 Prozent der Kosten nach der Arzneitaxe abzüglich Rezeptgebühr. -/
def heilmittelErsatz (arzneitaxe rezeptgebuehr : Nat) : Nat := arzneitaxe * 80 / 100 - rezeptgebuehr

/-- § 85 Abs 2 lit c: Ohne Sachleistungsanspruch Ersatz nach dem Vergütungstarif der Satzung, höchstens 80 Prozent der
    erwachsenen Kosten; `tarif` ist der Betrag nach dem Tarif.
    @key p85/abs2/litc -/
def kostenersatzOhneVertrag (tarif kosten : Nat) : Nat := Nat.min tarif (kosten * 80 / 100)

/-- § 85 Abs 4 Satz 1 und 2: Fehlt ein Vertrag, gibt es Geldleistung: nach lit c, für Versicherte, die vorher Sachleistungen
    hatten, nach lit b.
    @key p85/abs4/satz1
    @key p85/abs4/satz2 -/
def ohneVertragRegel (vorherSachleistung : Bool) (tarif kosten sachleistungskosten kostenanteil : Nat) : Nat :=
  if vorherSachleistung then kostenersatzSachleistungNichtGenutzt sachleistungskosten kostenanteil
  else kostenersatzOhneVertrag tarif kosten

/-- § 85 Abs 3 Satz 2 mit Satzung § 27: Die Satzung sieht Geldleistung (Arzt und Zahn) vor für ausschließlich nach dem GSVG
    Pflichtversicherte mit Einkommen ab dem Zwölffachen der Höchstbeitragsgrundlage (Z 1), für Weiterversicherte mit Beiträgen
    nach § 30 Abs 1 (Z 2) und bei entsprechender Pension oder Summe aus Pension und Einkommen (Z 3).
    @key p85/abs3/satz2
    @key p85/abs3/z1
    @key p85/abs3/z2
    @key p85/abs3/z3 -/
def geldleistungsberechtigt (nurGsvgPflichtversichert weiterversichertNach30Abs1 pensionOderSumme : Wertung)
    (einkommenCent hbgMonatCent : Nat) : Wertung :=
  oder (und nurGsvgPflichtversichert (ofBool (decide (12 * hbgMonatCent ≤ einkommenCent))))
    (oder weiterversichertNach30Abs1 (und pensionOderSumme (ofBool (decide (12 * hbgMonatCent ≤ einkommenCent)))))

/-- § 85 Abs 3 Schlussteil Satz 1: Bare Leistungen höchstens 80 Prozent der tatsächlich erwachsenen Kosten.
    @key p85/abs3/s1/satz1 -/
def bareLeistung (tarif kosten : Nat) : Nat := kostenersatzOhneVertrag tarif kosten

/-- § 85 Abs 5: Sachleistungsanspruch steht jedenfalls zu, wenn die Pflichtversicherung nur auf selbständiger Erwerbstätigkeit
    mit vorläufiger Beitragsgrundlage nach § 25a Abs 1 Z 1 beruht (Z 1), Beiträge von der Höchstbeitragsgrundlage nach § 27
    Abs 5 erster Satz zu leisten sind (Z 2) oder die Grundlage nach § 25a Abs 5 ermittelt wurde (Z 3).
    @key p85/abs5/satz1
    @key p85/abs5/z1
    @key p85/abs5/z2
    @key p85/abs5/z3 -/
def sachleistungGesichert (nurAufSelbstaendigkeitMitVorlaeufigerBgl hoechstbeitrag27Abs5 bglNach25aAbs5 : Wertung) : Wertung :=
  if oder nurAufSelbstaendigkeitMitVorlaeufigerBgl (oder hoechstbeitrag27Abs5 bglNach25aAbs5) = .ja then .ja else .offen

/-- § 85a Abs 1 Schlussteil Satz 4 mit § 9 Abs 2 und 3: Die Erklärung, die Option zu beenden, wirkt frühestens zum Ende des auf
    den Beginn folgenden Kalenderjahres, danach jeweils zum Ende eines Kalenderjahres.
    @key p85a/abs1/s1/satz4 -/
def optionEndeFruehestens (beginn : Datum) : Datum := ⟨beginn.jahr + 1, 12, 31⟩

theorem leistungsart_beispiele :
    geldleistung nein ja ja nein = nein ∧ geldleistung ja ja ja nein = ja ∧ geldleistung nein nein ja ja = ja ∧
    geldleistung nein ja nein nein = ja ∧ geldleistung nein ja nein ja = nein ∧ kostenersatzSachleistungNichtGenutzt 10000 2000 = 8000 ∧
    kostenersatzSachleistungNichtGenutzt 1000 2000 = 0 ∧ heilmittelErsatz 5000 755 = 3245 ∧
    kostenersatzOhneVertrag 9000 10000 = 8000 ∧ kostenersatzOhneVertrag 5000 10000 = 5000 ∧
    ohneVertragRegel true 9000 10000 6000 1000 = 5000 ∧ ohneVertragRegel false 9000 10000 6000 1000 = 8000 ∧
    bareLeistung 9000 10000 = 8000 := by decide

theorem gsvg_berechtigung_beispiele :
    geldleistungsberechtigt ja nein nein 10374000 864500 = ja ∧ geldleistungsberechtigt ja nein nein 10373999 864500 = nein ∧
    geldleistungsberechtigt nein ja nein 0 864500 = ja ∧ geldleistungsberechtigt nein nein ja 10374000 864500 = ja ∧
    geldleistungsberechtigt nein nein ja 10373999 864500 = nein ∧
    sachleistungGesichert ja nein nein = ja ∧ sachleistungGesichert nein ja nein = ja ∧
    sachleistungGesichert nein nein ja = ja ∧ sachleistungGesichert nein nein nein = offen ∧
    optionEndeFruehestens ⟨2026, 3, 1⟩ = ⟨2027, 12, 31⟩ := by decide

/-! ## § 86: Kostenanteil -/

/-- § 86 Abs 1 Schlussteil Satz 1: Die Satzung darf den Kostenanteil auf höchstens 30 Prozent der Kosten des Trägers setzen.
    @key p86/abs1/s1/satz1 -/
def satzungZulaessig (prozent : Nat) : Bool := decide (prozent ≤ 30)

/-- Art der Sachleistung nach der Satzung § 28. -/
inductive Leistung where
  /-- Sachleistung im Allgemeinen (§ 28 Abs 1). -/
  | allgemein
  /-- Metallgerüstprothesen und Voll- oder Verblendkronen an Klammerzähnen (§ 28 Abs 2 Z 1 und 2). -/
  | zahnprothese
  /-- Kieferorthopädie auf abnehmbaren Geräten und Reparaturen daran (§ 28 Abs 2 Z 3 und 4). -/
  | kieferorthopaedieAbnehmbar
  /-- Ambulante Leistung, die der Landesgesundheitsfonds abgilt. -/
  | ambulanzFonds
  /-- Anstaltspflege. -/
  | anstaltspflege
  deriving DecidableEq, Repr

/-- § 86 Abs 1 Satz 1 und Schlussteil Satz 2 und 3 mit Satzung § 28: Der Kostenanteil in Prozent. Anstaltspflege: keiner nach
    diesem Absatz (`none`). `gesundheitsziel` ist die Reduktion auf 10 Prozent nach § 28 Abs 3 (nur für ärztliche Hilfe und
    Zahn, nicht für die Leistungen des Abs 2), `wiederholt` die weitere auf 5 Prozent (Abs 4).
    @key p86/abs1/satz1
    @key p86/abs1/s1/satz2
    @key p86/abs1/s1/satz3 -/
def prozent (l : Leistung) (gesundheitsziel wiederholt : Bool) : Option Nat :=
  match l with
  | .anstaltspflege => none
  | .zahnprothese => some 25
  | .kieferorthopaedieAbnehmbar => some 30
  | .ambulanzFonds => some 20
  | .allgemein => some (if wiederholt then 5 else if gesundheitsziel then 10 else 20)

/-- § 86 Abs 1 Schlussteil Satz 3 mit Satzung § 11: Pauschalbetrag je Kalendervierteljahr, Krankenhaus und Person in Cent, von
    dem 20 Prozent zu zahlen sind; `none` für andere Jahre. -/
def ambulanzPauschale : Nat → Option Nat
  | 2026 => some 13626
  | 2027 => some 14159
  | _ => none

/-- § 86 Abs 1 Satz 1 und Abs 7: Der zu zahlende Kostenanteil in Cent: Prozent der Kosten des Trägers, abzüglich Zahlungen
    anderer gesetzlicher Stellen (nicht unter null, Bruchteile abgerundet).
    @key p86/abs7 -/
def betrag (kostenTraeger prozentsatz anderweitigGezahlt : Nat) : Nat := kostenTraeger * prozentsatz / 100 - anderweitigGezahlt

/-- § 86 Abs 5: Kein Kostenanteil. -/
inductive Befreiung where
  /-- lit a: Sachleistungen nach §§ 88, 89, 89a, 99, 101, 102 Abs 2 und Leistungen nach §§ 94a, 99a (ohne die Zuzahlung nach
      § 99a Abs 7). -/
  | vorsorgeOderMutterschaft
  | anzeigepflichtigeKrankheit
  | dialyseNiereninsuffizienz
  | organspende
  /-- lit e: Angehörige Kinder nach § 83 Abs 2 Z 2 bis 6, ausgenommen nicht unter § 94a fallende Kieferregulierungen. -/
  | angehoerigesKind
  deriving DecidableEq, Repr

/-- § 86 Abs 5: Entfällt der Kostenanteil? `kieferregulierungNichtNach94a` ist die Ausnahme in lit e.
    @key p86/abs5/satz1
    @key p86/abs5/lita
    @key p86/abs5/litb
    @key p86/abs5/litc
    @key p86/abs5/litd
    @key p86/abs5/lite -/
def befreit (gruende : Befreiung → Wertung) (kieferregulierungNichtNach94a : Wertung) : Wertung :=
  oder (gruende .vorsorgeOderMutterschaft) (oder (gruende .anzeigepflichtigeKrankheit)
    (oder (gruende .dialyseNiereninsuffizienz) (oder (gruende .organspende)
      (und (gruende .angehoerigesKind) (nicht kieferregulierungNichtNach94a)))))

/-- § 86 Abs 6: Der Träger kann von der Einhebung absehen (Ermessen, die Aufzählung ist abschließend): a) Anteil höchstens
    1,09 € und unverhältnismäßige Kosten, b) Pauschalvergütung, c) rückwirkende Erhöhung (für den erhöhten Teil), d) besondere
    soziale Schutzbedürftigkeit, ohne dass § 93 Abs 2 oder 2a gilt.
    @key p86/abs6/satz1
    @key p86/abs6/lita
    @key p86/abs6/litb
    @key p86/abs6/litc
    @key p86/abs6/litd -/
def absehenErlaubt (anteilCent : Nat) (unverhaeltnismaessigeKosten pauschalverguetung rueckwirkendeErhoehung
    sozialSchutzbeduerftig paragraph93Abs2oder2a : Wertung) : Wertung :=
  oder (und (ofBool (decide (anteilCent ≤ 109))) unverhaeltnismaessigeKosten)
    (oder pauschalverguetung (oder rueckwirkendeErhoehung (und sozialSchutzbeduerftig (nicht paragraph93Abs2oder2a))))

/-- Wer den Kostenanteil einhebt. -/
inductive Einheber where
  | vertragspartner
  /-- Der Versicherungsträger, nachträglich. -/
  | traeger
  deriving DecidableEq, Repr

/-- § 86 Abs 3 Satz 1: Eingehoben wird der Anteil bei Vereinbarung mit den Vertragspartnern von diesen, sonst nachträglich vom
    Träger.
    @key p86/abs3/satz1 -/
def einheber (vereinbarung : Bool) : Einheber := if vereinbarung then .vertragspartner else .traeger

/-- § 86 Abs 3 Satz 2: Bei Einhebung durch den Träger ist längstens binnen eines Monats nach der Vorschreibung zu zahlen. Ob das
    Fristende an einem freien Tag rückt, ist offen.
    @key p86/abs3/satz2 -/
def zahlungRechtzeitig (vorschreibung zahlungstag : Datum) : Wertung :=
  Grundlagen.MaterielleFrist.inFristVerschiebungOffen (Grundlagen.Fristende.argKalender .offen) (vorschreibung.plusMonate 1)
    zahlungstag

/-- Satzung § 30: Versicherte, deren Kostenanteile fünf Prozent ihres Jahreseinkommens erreichen, sind für das Übrige befreit.
    Gezählt werden nur die Anteile nach § 86 Abs 1 für ärztliche Hilfe, monatlich erneuerte Heilbehelfe und Zahnbehandlung
    (ohne die Leistungen nach § 28 Abs 2), die Ermäßigungen nach § 28 Abs 3 bis 5 bleiben dabei außer Betracht; `schonGezahlt`
    und `neuerAnteil` sind solche Anteile. Als Jahreseinkommen mindestens das Zwölffache der Mindestbeitragsgrundlage (§ 25
    Abs 4). Gibt den noch zu zahlenden Teil des neuen Anteils in Cent. -/
def mitObergrenze (jahreseinkommenCent mindestJahresCent schonGezahlt neuerAnteil : Nat) : Nat :=
  Nat.min neuerAnteil (Nat.max jahreseinkommenCent mindestJahresCent * 5 / 100 - schonGezahlt)

/-- Höhe des Selbstbehalts (20, 10, 5, 25, 30 Prozent), Pauschale in der Ambulanz, Kinder frei, Anrechnung und Obergrenze. -/
theorem kostenanteil_beispiele :
    prozent .allgemein false false = some 20 ∧ prozent .allgemein true false = some 10 ∧
    prozent .allgemein true true = some 5 ∧ prozent .zahnprothese true true = some 25 ∧
    prozent .kieferorthopaedieAbnehmbar false false = some 30 ∧ prozent .ambulanzFonds true false = some 20 ∧
    prozent .anstaltspflege false false = none ∧ satzungZulaessig 30 = true ∧ satzungZulaessig 31 = false ∧
    ambulanzPauschale 2026 = some 13626 ∧ ambulanzPauschale 2027 = some 14159 ∧ ambulanzPauschale 2028 = none ∧
    betrag 10000 20 0 = 2000 ∧ betrag 10000 20 500 = 1500 ∧ betrag 10000 20 3000 = 0 ∧
    befreit (fun g => ofBool (g == .angehoerigesKind)) nein = ja ∧
    befreit (fun g => ofBool (g == .angehoerigesKind)) ja = nein ∧
    befreit (fun g => ofBool (g == .organspende)) ja = ja ∧ befreit (fun _ => nein) nein = nein ∧
    mitObergrenze 6000000 0 290000 20000 = 10000 ∧ mitObergrenze 6000000 0 300000 20000 = 0 ∧
    mitObergrenze 0 6613200 0 400000 = 330660 := by decide

theorem gsvg_absehen_beispiele :
    absehenErlaubt 109 ja nein nein nein nein = ja ∧ absehenErlaubt 110 ja nein nein nein nein = nein ∧
    absehenErlaubt 500 nein ja nein nein nein = ja ∧ absehenErlaubt 500 nein nein ja nein nein = ja ∧
    absehenErlaubt 500 nein nein nein ja nein = ja ∧ absehenErlaubt 500 nein nein nein ja ja = nein ∧
    einheber true = .vertragspartner ∧ einheber false = .traeger ∧
    zahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = ja ∧ zahlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = nein ∧
    zahlungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 4, 13⟩ = offen ∧ zahlungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 4, 14⟩ = nein := by decide +kernel

/-- Einzelfälle: jeder Versicherungsfall nach dem Ende und nach der Ruhendmeldung, die 91. Tage, Hausgemeinschaft, Stiefkind,
    Auslandsausschluss, jeder Ausschlussgrund und jede Befreiung. -/
theorem gsvg_grenzfaelle :
    erkrankungNachEnde .zahn ja nein ⟨2026, 6, 30⟩ ⟨2026, 8, 11⟩ ⟨2026, 8, 20⟩ = ja ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 6, 30⟩ ⟨2026, 8, 11⟩ ⟨2026, 9, 29⟩ = ja ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 6, 30⟩ ⟨2026, 8, 11⟩ ⟨2026, 11, 10⟩ = offen ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 6, 30⟩ ⟨2026, 8, 11⟩ ⟨2026, 11, 11⟩ = nein ∧
    nachRuhendmeldung .krankheit ja ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ = ja ∧ nachRuhendmeldung .zahn ja ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ = ja ∧
    nachRuhendmeldung .mutterschaft ja ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ = ja ∧
    hausgemeinschaft nein nein ja = ja ∧ hausgemeinschaft nein ja nein = ja ∧ hausgemeinschaft nein nein nein = nein ∧
    stiefkind true false = true ∧ stiefkind false false = false ∧ stiefkind true true = false ∧
    auslandsausschluss false ja nein nein ja nein = ja ∧ auslandsausschluss false ja nein ja nein nein = ja ∧
    auslandsausschluss false ja ja nein nein nein = ja ∧ auslandsausschluss false ja nein nein nein ja = ja ∧
    auslandsausschluss false ja nein nein nein nein = nein ∧
    auslandsausschluss true ja nein ja nein nein = nein ∧ auslandsausschluss true ja nein nein nein ja = nein ∧
    auslandsausschluss true ja ja nein nein nein = ja ∧ auslandsausschluss true ja nein nein ja nein = ja ∧
    auslandsausschluss true nein nein ja nein nein = ja ∧ auslandsausschluss true offen nein ja nein nein = offen ∧
    auslandsausschluss true offen ja nein nein nein = ja ∧
    auslandsausschluss true nein nein ja nein nein = ja ∧ auslandsausschluss true nein nein nein ja nein = ja ∧
    auslandsausschluss true nein nein nein nein ja = ja ∧ auslandsausschluss true nein ja nein nein nein = ja ∧
    auslandsausschluss true nein nein nein nein nein = nein ∧
    haushaltsangehoerig (some true) 0 nein nein ja ja nein = ja ∧
    haushaltsangehoerig (some false) 0 nein nein ja ja nein = nein ∧
    ([Ausschlussgrund.berufsgruppeNach5Abs1, .personNach4Abs2Z2, .freiberufler, .pensionNachFsvg1978, .notarversorgung,
      .versorgungsleistungKammer].all fun g =>
        ausgeschlossenNachAbs6 .haushaltsfuehrend (fun x => ofBool (x == g)) == ja) = true ∧
    ausgeschlossenNachAbs6 .ehegatteOderPartner (fun _ => ja) = ja ∧ ausgeschlossenNachAbs6 .pflegend (fun _ => ja) = ja ∧
    haushaltsangehoerig none 10 ja ja nein nein nein = ja ∧ haushaltsangehoerig none 10 nein ja nein nein nein = nein ∧
    haushaltsangehoerig none 10 ja nein nein nein nein = nein ∧ haushaltsangehoerig none 9 ja ja nein nein nein = nein ∧
    pflegendeAngehoerige nein 3 ja ja ja = nein ∧ pflegendeAngehoerige ja 2 ja ja ja = nein ∧
    pflegendeAngehoerige ja 3 nein ja ja = nein ∧ pflegendeAngehoerige ja 3 ja nein ja = nein ∧
    pflegendeAngehoerige ja 3 ja ja nein = nein ∧ pflegendeAngehoerige ja 3 ja ja ja = ja ∧
    ([Befreiung.vorsorgeOderMutterschaft, .anzeigepflichtigeKrankheit, .dialyseNiereninsuffizienz, .organspende,
      .angehoerigesKind].all fun g => befreit (fun x => ofBool (x == g)) nein == ja) = true := by decide +kernel

end AustrianLawLean.GSVG.KvAnspruch
