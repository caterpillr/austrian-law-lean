import AustrianLawLean.WEG.FortsetzungBaufuehrungInsolvenz
import AustrianLawLean.WEG.NutzflaecheNutzwert
import AustrianLawLean.WEG.MietverhaeltnisEinverleibung

/-!
# Vorläufiges Wohnungseigentum des Alleineigentümers (§§ 45–50 WEG 2002)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 45 (`NOR40080399`), § 46 (`NOR40029931`), § 47 (`NOR40029932`), § 48 (`NOR40029933`), § 49 (`NOR40029934`), § 50 (`NOR40029935`).

Zitate:
* **§ 45 WEG 2002:**
  * § 45 Abs 1 Satz 1: „Der Alleineigentümer einer Liegenschaft kann vorläufiges Wohnungseigentum auf Grundlage einer schriftlichen Errichtungserklärung (Wohnungseigentumsstatut) begründen.“
  * § 45 Abs 1 Satz 2: „Das Wohnungseigentumsstatut tritt dabei an die Stelle des Wohnungseigentumsvertrags.“
  * § 45 Abs 2 Satz 1: „Das Wohnungseigentumsstatut hat zu enthalten:“
  * § 45 Abs 2 Z 1: „die Bezeichnung der Liegenschaft,“
  * § 45 Abs 2 Z 2: „die Bezeichnung der wohnungseigentumstauglichen Objekte, an denen vorläufiges Wohnungseigentum begründet werden soll, nach ihrer Art (Wohnung, sonstige selbständige Räumlichkeit oder Kraftfahrzeug-Abstellplatz) und ihrer Lage,“
  * § 45 Abs 2 Z 3: „die Erklärung des Alleineigentümers der Liegenschaft, an diesen Objekten vorläufiges Wohnungseigentum begründen zu wollen, und“
  * § 45 Abs 2 Z 4: „die Nutzflächen und Nutzwerte der wohnungseigentumstauglichen Objekte, an denen vorläufiges Wohnungseigentum begründet werden soll.“
  * § 45 Abs 3: „Die Begründung von vorläufigem Wohnungseigentum ist nur zulässig, wenn sie sich auf alle wohnungseigentumstauglichen Objekte bezieht, die nach der Widmung des Alleineigentümers als Wohnungseigentumsobjekte vorgesehen sind.“
  * § 45 Abs 4 Satz 1: „Das vorläufige Wohnungseigentum des Alleineigentümers wird durch die Einverleibung in das Grundbuch begründet; dabei ist in der Aufschrift des Gutsbestandsblatts die Bezeichnung … Vorläufiges Wohnungseigentum … einzutragen.“
  * § 45 Abs 4 Satz 2: „Die Regelungen des § 6 sind mit der Maßgabe anzuwenden, dass anstelle der schriftlichen Vereinbarung der Miteigentümer das Wohnungseigentumsstatut vorzulegen ist.“
* **§ 46 WEG 2002:**
  * § 46: „Die dreijährige Frist nach § 5 Abs. 2 beginnt im Fall des vorläufigen Wohnungseigentums erst mit dem Erwerb von Miteigentum durch eine vom bisherigen Alleineigentümer verschiedene und mit diesem nicht durch ein familiäres oder wirtschaftliches Naheverhältnis verbundene Person.“
* **§ 47 WEG 2002:**
  * § 47 Satz 1: „Die Regelungen der §§ 9 und 10 gelten für das vorläufige Wohnungseigentum mit der Maßgabe, dass das in § 10 Abs. 1 jedem Miteigentümer eingeräumte Antragsrecht dem Alleineigentümer und das in dieser Bestimmung den Wohnungseigentumsbewerbern eingeräumte Antragsrecht den Miteigentumsbewerbern (§ 2 Abs. 6) zukommt.“
  * § 47 Satz 2: „Die einjährige Frist nach § 10 Abs. 2 beginnt vor dem Erwerb von Miteigentum durch eine vom bisherigen Alleineigentümer verschiedene und mit diesem nicht durch ein familiäres oder wirtschaftliches Naheverhältnis verbundene Person jedenfalls nicht zu laufen.“
* **§ 48 WEG 2002:**
  * § 48 Satz 1: „Für das vorläufige Wohnungseigentum des Alleineigentümers gelten insbesondere folgende Regelungen der übrigen Abschnitte dieses Bundesgesetzes nicht:“
  * § 48 Z 1: „die Bestimmung des § 4 über die Wirkung der Wohnungseigentumsbegründung auf ein bestehendes Mietverhältnis,“
  * § 48 Z 2: „die Regelungen des 4. Abschnitts über die Eigentümerpartnerschaft,“
  * § 48 Z 3: „die Regelungen des 6. Abschnitts über die Eigentümergemeinschaft, den Verwalter und das Vorzugspfandrecht,“
  * § 48 Z 4: „die Regelungen des 7. Abschnitts über die Verwaltung der Liegenschaft,“
  * § 48 Z 5: „die Bestimmung des § 36 über die Ausschließung von Wohnungseigentümern,“
  * § 48 Z 6: „die Bestimmung des § 52 über das wohnungseigentumsrechtliche Außerstreitverfahren mit Ausnahme der Regelungen über die Nutzwertfestsetzung.“
* **§ 49 WEG 2002:**
  * § 49 Abs 1 Satz 1: „Über die Dauer des vorläufigen Wohnungseigentums hinausreichende Festlegungen des Alleineigentümers der Liegenschaft - auf welche Weise immer sie getroffen werden - über die folgenden Angelegenheiten sind unwirksam, dies insbesondere mit der Rechtsfolge, dass Miteigentumsbewerber und spätere Wohnungseigentümer daran nicht gebunden sind:“
  * § 49 Abs 1 Z 1: „Benützungsregelung (§ 17),“
  * § 49 Abs 1 Z 2: „Gemeinschaftsordnung (§ 26),“
  * § 49 Abs 1 Z 3: „Höhe der Rücklage (§ 31),“
  * § 49 Abs 1 Z 4: „Versicherung der Liegenschaft (§ 28 Abs. 1 Z 4),“
  * § 49 Abs 1 Z 5: „Hausordnung (§ 28 Abs. 1 Z 7),“
  * § 49 Abs 1 Z 6: „Vermietung der allgemeinen Teile der Liegenschaft (§ 28 Abs. 1 Z 8 und 9),“
  * § 49 Abs 1 Z 7: „Bestellung eines Verwalters und Inhalt des Verwaltungsvertrags (§§ 19, 20, § 28 Abs. 1 Z 5),“
  * § 49 Abs 1 Z 8: „Aufnahme von Darlehen zur Erhaltung der Liegenschaft (§ 28 Abs. 1 Z 3),“
  * § 49 Abs 1 Z 9: „abweichende Aufteilungsschlüssel, abweichende Abrechnungseinheiten und abweichende Abstimmungseinheiten (§ 32 Abs. 2),“
  * § 49 Abs 1 Z 10: „verbrauchsabhängige Abrechnung (§ 32 Abs. 3),“
  * § 49 Abs 1 Z 11: „benützungsabhängige Einhebung der Energiekosten für Gemeinschaftsanlagen (§ 32 Abs. 4),“
  * § 49 Abs 1 Z 12: „Verteilung der Erträgnisse (§ 33),“
  * § 49 Abs 1 Z 13: „Rechnungslegung (§ 34),“
  * § 49 Abs 1 Z 14: „abweichende Abrechnungsperioden (§ 34 Abs. 2),“
  * § 49 Abs 1 Z 15: „Vorgangsweise bei Überschüssen und Fehlbeträgen aus der Abrechnung (§ 34 Abs. 4).“
  * § 49 Abs 2: „Abs. 1 gilt entsprechend für Festlegungen einer Eigentümergemeinschaft, die nur aus dem Wohnungseigentumsorganisator und einer mit diesem durch ein familiäres oder wirtschaftliches Naheverhältnis verbundenen Person besteht.“
* **§ 50 WEG 2002:**
  * § 50 Satz 1: „Die im 9. und 11.“
  * § 50 Satz 2: „Abschnitt den Wohnungseigentumsbewerbern eingeräumten Rechte kommen bei vorläufigem Wohnungseigentum des Alleineigentümers den Miteigentumsbewerbern zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: §§ 45, 46, 47, 48, 49, 50 (je 0 Treffer unter der Norm; ob Entscheidungen die
Bestimmungen anders zitieren, ist nicht geprüft). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 47 Satz 2 sagt nur, wann die Frist jedenfalls nicht läuft, nicht, wann sie beginnt, wenn das Ereignis des § 10 Abs 2 vor dem Erwerb eingetreten ist;
  das Modell rechnet bis zum Jahr ab Erwerb als rechtzeitig, danach nur mit der Lesart ‚Beginn mit dem Erwerb‘ als verspätet, sonst offen.
* §§ 46 und 47 Satz 2 verlangen, dass der Erwerber nicht nahestehend ist; § 51 verlangt nur eine andere Person als den Alleineigentümer.
* § 49 Abs 2 nennt ‚einer‘ verbundenen Person; ob auch mehrere verbundene Personen neben dem Organisator erfasst sind, bleibt offen.
* § 48 ‚insbesondere‘: Nicht genannte Regelungen sind damit nicht für anwendbar erklärt.
* § 46: Die Beschränkung des § 5 Abs 2 gilt ‚bis zum Ablauf von drei Jahren‘; solange die Frist nicht läuft (ohne Fremderwerb, vor dem Beginn)
  oder nicht abgelaufen ist, gilt sie. Ist das Naheverhältnis unentschieden, ist nur nach dem Jahrestag ab Erwerb offen.

## Befunde

* **Vorbehalt Naheverhältnis (`drei_jahre46_beispiele`):** Erwerb durch eine nahestehende Person setzt die dreijährige Frist nicht in Gang.
* **Nutzwertfrist (`antragsfrist47_beispiele`):** Vor dem Fremderwerb läuft die Jahresfrist nicht.
* **§ 44 für Miteigentumsbewerber (`bewerber44_vorlaeufig`):** Bei vorläufigem Wohnungseigentum entscheiden die Miteigentumsbewerber.

**Annahmen:** ‚Familiäres oder wirtschaftliches Naheverhältnis‘ ist eine Wertung. Fristen nach Jahren: Jahrestag, bei Fehlen der Monatsletzte.
Die drei Jahre nach § 5 Abs 2 sind reiner Zeitablauf (keine Handlung vor Ablauf): Das Ende an einem freien Tag rückt nicht
(`Grundlagen.Fristende.Fristfunktion.zeitablauf`; keine Entscheidung dazu).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 130 Mutanten, 111 gültig, 109 getötet, 2 überlebt, 19 ungültig. Beide Überlebenden sind gleichwertig
(Reihenfolge der beiden Glieder von `Wertung.und`; außerhalb der Frist ist der Erwerb ohnehin frei, die Eingabe zum Hauptverantwortlichen wirkt nicht).
Gezielte Mutanten an `fehlendeAngaben45` und `beilagen45` scheitern.

## Nicht modelliert

* Das Grundbuchsverfahren und die Wirkungen der Einverleibung außer den genannten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45–50 WEG 2002 | `maengel45_beispiele`, `drei_jahre46_beispiele`, `antragsfrist47_beispiele`, `abschnitt48_beispiele`, `unwirksam49_beispiele`, `bewerber44_vorlaeufig`

namespace AustrianLawLean.WEG.VorlaeufigesWohnungseigentum

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Fristfunktion kalender2026)
open AustrianLawLean.WEG.BewerberGrundbuch (Lage41)
open AustrianLawLean.WEG.NutzflaecheNutzwert (Fall9 Antragsrecht Antragsteller9 Ereignisse10 antragsrecht antragsfrist jahresfrist rechtzeitigBeantragt)
open AustrianLawLean.WEG.Begruendung (darfAbstellplatzErwerben)
open AustrianLawLean.WEG.MietverhaeltnisEinverleibung (Antrag6 Beilage fehlendeBeilagen musterAntrag)

/-! ## § 45: Begründung -/

/-- Was das Wohnungseigentumsstatut nach § 45 Abs 2 enthält. -/
structure Statut45 where
  /-- Z 1: Bezeichnung der Liegenschaft. -/
  liegenschaft : Bool
  /-- Z 2: Art der Objekte. -/
  objektArt : Bool
  /-- Z 2: Lage der Objekte. -/
  objektLage : Bool
  /-- Z 3: Erklärung des Alleineigentümers. -/
  erklaerung : Bool
  /-- Z 4: Nutzflächen. -/
  nutzflaechen : Bool
  /-- Z 4: Nutzwerte. -/
  nutzwerte : Bool
  deriving DecidableEq, Repr

/-- Eine Angabe nach § 45 Abs 2. -/
inductive Angabe45 where
  | liegenschaft | objektArt | objektLage | erklaerung | nutzflaechen | nutzwerte
  deriving DecidableEq, Repr

/-- § 45 Abs 2: Die Angaben, die dem Statut fehlen.

    @key p45/abs2/satz1
    @key p45/abs2/z1
    @key p45/abs2/z2
    @key p45/abs2/z3
    @key p45/abs2/z4 -/
def fehlendeAngaben45 (s : Statut45) : List Angabe45 :=
  (if s.liegenschaft then [] else [.liegenschaft]) ++ (if s.objektArt then [] else [.objektArt]) ++
  (if s.objektLage then [] else [.objektLage]) ++ (if s.erklaerung then [] else [.erklaerung]) ++
  (if s.nutzflaechen then [] else [.nutzflaechen]) ++ (if s.nutzwerte then [] else [.nutzwerte])

/-- Ein vollständiges Statut. -/
def musterStatut : Statut45 := ⟨true, true, true, true, true, true⟩

/-- Jede Angabe einzeln fehlend. -/
theorem statut45_beispiele :
    fehlendeAngaben45 musterStatut = [] ∧
    fehlendeAngaben45 { musterStatut with liegenschaft := false } = [.liegenschaft] ∧
    fehlendeAngaben45 { musterStatut with objektArt := false } = [.objektArt] ∧
    fehlendeAngaben45 { musterStatut with objektLage := false } = [.objektLage] ∧
    fehlendeAngaben45 { musterStatut with erklaerung := false } = [.erklaerung] ∧
    fehlendeAngaben45 { musterStatut with nutzflaechen := false } = [.nutzflaechen] ∧
    fehlendeAngaben45 { musterStatut with nutzwerte := false } = [.nutzwerte] := by decide

/-- Die Lage vor der Begründung. -/
structure Lage45 where
  /-- Die begründende Person ist Alleineigentümer der Liegenschaft. -/
  alleineigentuemer : Bool
  /-- Die Errichtungserklärung ist schriftlich. -/
  schriftlich : Bool
  /-- Inhalt des Statuts. -/
  statut : Statut45
  /-- Die Begründung erfasst alle nach der Widmung vorgesehenen wohnungseigentumstauglichen Objekte. -/
  alleGewidmetenObjekte : Bool
  deriving DecidableEq, Repr

/-- Was gegen die Begründung spricht. -/
inductive Mangel45 where
  | keinAlleineigentuemer
  | nichtSchriftlich
  | angabeFehlt (a : Angabe45)
  | nichtAlleObjekte
  deriving DecidableEq, Repr

/-- § 45 Abs 1 Satz 1, Abs 2 und Abs 3: die fehlenden Voraussetzungen. Die Begründung steht nur dem Alleineigentümer auf schriftlicher Grundlage offen
    (Abs 1 Satz 1), und sie ist nur zulässig, wenn sie sich auf alle gewidmeten Objekte bezieht (Abs 3).

    @key p45/abs1/satz1
    @key p45/abs3 -/
def maengel45 (l : Lage45) : List Mangel45 :=
  (if l.alleineigentuemer then [] else [.keinAlleineigentuemer]) ++
  (if l.schriftlich then [] else [.nichtSchriftlich]) ++
  (fehlendeAngaben45 l.statut).map .angabeFehlt ++
  (if l.alleGewidmetenObjekte then [] else [.nichtAlleObjekte])

/-- Eine vollständige Lage. -/
def musterLage : Lage45 := ⟨true, true, musterStatut, true⟩

/-- Alles da; je ein Merkmal fehlt. -/
theorem maengel45_beispiele :
    maengel45 musterLage = [] ∧
    maengel45 { musterLage with alleineigentuemer := false } = [.keinAlleineigentuemer] ∧
    maengel45 { musterLage with schriftlich := false } = [.nichtSchriftlich] ∧
    maengel45 { musterLage with statut := { musterStatut with nutzwerte := false } } = [.angabeFehlt .nutzwerte] ∧
    maengel45 { musterLage with alleGewidmetenObjekte := false } = [.nichtAlleObjekte] := by decide

/-- § 45 Abs 4 Satz 1: Das vorläufige Wohnungseigentum wird durch die Einverleibung begründet: ohne sie nicht; mit ihr und ohne Mangel ja; trotz
    Mangel einverleibt: offen.

    @key p45/abs4/satz1 -/
def begruendet45 (l : Lage45) (einverleibt : Bool) : Wertung :=
  if !einverleibt then .nein else if maengel45 l = [] then .ja else .offen

/-- Die drei Ausgänge. -/
theorem begruendet45_beispiele :
    begruendet45 musterLage false = .nein ∧ begruendet45 musterLage true = .ja ∧
    begruendet45 { musterLage with alleGewidmetenObjekte := false } true = .offen ∧
    begruendet45 { musterLage with alleGewidmetenObjekte := false } false = .nein := by decide

/-- § 45 Abs 4 Satz 1 zweiter Halbsatz: Die Bezeichnung in der Aufschrift des Gutsbestandsblatts.

    @key p45/abs4/satz1 -/
def aufschrift45 (vorlaeufig : Bool) : Option String := if vorlaeufig then some "Vorläufiges Wohnungseigentum" else none

/-- Nur bei vorläufigem Wohnungseigentum wird die Bezeichnung eingetragen. -/
theorem aufschrift45_beispiele : aufschrift45 true = some "Vorläufiges Wohnungseigentum" ∧ aufschrift45 false = none := by decide

/-- § 45 Abs 1 Satz 2 und Abs 4 Satz 2: Die Beilagen nach § 6 (`WEG.MietverhaeltnisEinverleibung.fehlendeBeilagen`) mit der Maßgabe, dass das
    Statut anstelle der schriftlichen Vereinbarung der Miteigentümer vorzulegen ist: Der Titel wird wie der Vertrag behandelt.

    @key p45/abs1/satz2
    @key p45/abs4/satz2 -/
def beilagen45 (statutBeigelegt : Bool) (a : Antrag6) : List Beilage :=
  fehlendeBeilagen { a with vorhaben := { a.vorhaben with titel := .wohnungseigentumsvertrag }, vereinbarungBeigelegt := statutBeigelegt }

/-- Die Vereinbarung der Miteigentümer ersetzt das Statut nicht: Ihr Vorliegen ändert nichts. -/
theorem vereinbarung_ohne_einfluss45 (s : Bool) (a : Antrag6) (b : Bool) :
    beilagen45 s { a with vereinbarungBeigelegt := b } = beilagen45 s a := rfl

/-- Mit Statut nichts offen, ohne Statut fehlt der Titel. -/
theorem beilagen45_beispiele :
    beilagen45 true musterAntrag = [] ∧ beilagen45 false musterAntrag = [.titel] := by decide

/-! ## §§ 46, 47: Fristbeginn durch Fremderwerb -/

/-- Ein Erwerb von Miteigentum. -/
structure Erwerb where
  /-- Zeitpunkt. -/
  datum : Datum
  /-- Die erwerbende Person ist eine andere als der bisherige Alleineigentümer. -/
  verschieden : Bool
  /-- Familiäres Naheverhältnis zu ihm. -/
  familiaer : Wertung
  /-- Wirtschaftliches Naheverhältnis zu ihm. -/
  wirtschaftlich : Wertung
  deriving DecidableEq, Repr

/-- § 46 und § 47 Satz 2: Erwerb durch eine vom bisherigen Alleineigentümer verschiedene und nicht durch ein familiäres oder wirtschaftliches
    Naheverhältnis verbundene Person. -/
def fremderwerb (e : Erwerb) : Wertung :=
  if !e.verschieden then .nein else Wertung.und (Wertung.nicht e.familiaer) (Wertung.nicht e.wirtschaftlich)

/-- Ein fremder Erwerber; eines der beiden Verhältnisse schließt aus; dieselbe Person nie. -/
theorem fremderwerb_beispiele :
    fremderwerb ⟨⟨2026, 1, 1⟩, true, .nein, .nein⟩ = .ja ∧ fremderwerb ⟨⟨2026, 1, 1⟩, true, .ja, .nein⟩ = .nein ∧
    fremderwerb ⟨⟨2026, 1, 1⟩, true, .nein, .ja⟩ = .nein ∧ fremderwerb ⟨⟨2026, 1, 1⟩, false, .nein, .nein⟩ = .nein ∧
    fremderwerb ⟨⟨2026, 1, 1⟩, true, .offen, .nein⟩ = .offen ∧ fremderwerb ⟨⟨2026, 1, 1⟩, false, .offen, .offen⟩ = .nein := by decide

/-- Wann eine Frist beginnt. -/
inductive Beginn46 where
  /-- Ab diesem Tag. -/
  | ab (tag : Datum)
  /-- Noch nicht. -/
  | nochNicht
  /-- Offen (Naheverhältnis unentschieden): Läuft die Frist, dann ab diesem Tag. -/
  | offen (tag : Datum)
  deriving DecidableEq, Repr

/-- § 46 und § 47 Satz 2: Der Beginn mit dem ersten Fremderwerb; ohne Erwerb oder nur durch nahestehende Personen läuft nichts.

    @key p46/t1
    @key p47/t1/satz2 -/
def fristbeginn46 (e : Option Erwerb) : Beginn46 :=
  match e with
  | none => .nochNicht
  | some x =>
    match fremderwerb x with
    | .ja => .ab x.datum
    | .nein => .nochNicht
    | .offen => .offen x.datum

/-- Ohne Erwerb, durch Nahestehende, durch Fremde, offen. -/
theorem fristbeginn46_beispiele :
    fristbeginn46 none = .nochNicht ∧ fristbeginn46 (some ⟨⟨2026, 1, 1⟩, true, .ja, .nein⟩) = .nochNicht ∧
    fristbeginn46 (some ⟨⟨2026, 1, 1⟩, true, .nein, .nein⟩) = .ab ⟨2026, 1, 1⟩ ∧
    fristbeginn46 (some ⟨⟨2026, 1, 1⟩, true, .offen, .nein⟩) = .offen ⟨2026, 1, 1⟩ := by decide

/-- § 46: Gilt am `tag` noch die dreijährige Beschränkung nach § 5 Abs 2 (`ja`: innerhalb)? Sie gilt ‚bis zum Ablauf von drei Jahren‘: Läuft die
    Frist noch nicht (kein Fremderwerb, vor dem Beginn) oder ist sie nicht abgelaufen, ja; nach dem Jahrestag nein. Die drei Jahre sind reiner
    Zeitablauf, ein freier Tag am Ende rückt nicht. Ist das Naheverhältnis unentschieden, ist nur nach dem Jahrestag ab Erwerb offen.

    @key p46/t1 -/
def innerhalbDreiJahre46 (k : Fristkalender) (b : Beginn46) (tag : Datum) : Wertung :=
  let bisJahrestag (d : Datum) := (Fristfunktion.zeitablauf.ende k (Datum.toTag (Datum.plusJahre d 3))).rechtzeitig (Datum.toTag tag)
  match b with
  | .ab d => bisJahrestag d
  | .nochNicht => .ja
  | .offen d => if bisJahrestag d = .ja then .ja else .offen

/-- Beginn 13. 6. 2024: bis 13. 6. 2027 (ein Sonntag) ja, ab 14. nein, auch vor dem Beginn ja; ohne Fremderwerb ja; offenes Naheverhältnis ab
    14. offen. -/
theorem drei_jahre46_beispiele :
    innerhalbDreiJahre46 kalender2026 (.ab ⟨2024, 6, 13⟩) ⟨2024, 6, 13⟩ = .ja ∧
    innerhalbDreiJahre46 kalender2026 (.ab ⟨2024, 6, 13⟩) ⟨2027, 6, 13⟩ = .ja ∧
    innerhalbDreiJahre46 kalender2026 (.ab ⟨2024, 6, 13⟩) ⟨2027, 6, 14⟩ = .nein ∧
    innerhalbDreiJahre46 kalender2026 (.ab ⟨2024, 6, 13⟩) ⟨2024, 6, 12⟩ = .ja ∧
    innerhalbDreiJahre46 kalender2026 .nochNicht ⟨2030, 1, 1⟩ = .ja ∧
    innerhalbDreiJahre46 kalender2026 (.offen ⟨2024, 6, 13⟩) ⟨2027, 6, 13⟩ = .ja ∧
    innerhalbDreiJahre46 kalender2026 (.offen ⟨2024, 6, 13⟩) ⟨2027, 6, 14⟩ = .offen := by
  decide +kernel

/-- §§ 46 mit § 5 Abs 2: Darf jemand den (weiteren) Abstellplatz erwerben (`WEG.Begruendung.darfAbstellplatzErwerben`)? Steht nicht fest, ob die
    drei Jahre laufen, werden beide Fälle gerechnet: stimmen sie überein, ist das die Antwort.

    @key p46/t1 -/
def abstellplatz46 (innerhalb : Wertung) (bedarfsobjekte bereits ueberzaehlige : Nat) (hauptverantwortlicher : Bool) : Wertung :=
  match innerhalb with
  | .ja => .ofBool (darfAbstellplatzErwerben true bedarfsobjekte bereits ueberzaehlige hauptverantwortlicher)
  | .nein => .ofBool (darfAbstellplatzErwerben false bedarfsobjekte bereits ueberzaehlige hauptverantwortlicher)
  | .offen => if darfAbstellplatzErwerben true bedarfsobjekte bereits ueberzaehlige hauptverantwortlicher then .ja else .offen

/-- Innerhalb der Frist braucht es ein Bedarfsobjekt, danach nicht; offen nur, wo es darauf ankommt. Ohne Fremderwerb gilt die Beschränkung. -/
theorem abstellplatz46_beispiele :
    abstellplatz46 .ja 0 0 0 false = .nein ∧ abstellplatz46 .nein 0 0 0 false = .ja ∧ abstellplatz46 .offen 0 0 0 false = .offen ∧
    abstellplatz46 .offen 1 0 0 false = .ja ∧ abstellplatz46 .ja 1 0 0 false = .ja ∧
    abstellplatz46 (innerhalbDreiJahre46 kalender2026 .nochNicht ⟨2030, 1, 1⟩) 0 0 0 false = .nein := by decide +kernel

/-! ## § 47: Nutzwerte bei vorläufigem Wohnungseigentum -/

/-- § 47 Satz 1: Das Antragsrecht des § 10 Abs 1, das dort jedem Miteigentümer zusteht, kommt dem Alleineigentümer zu, das der
    Wohnungseigentumsbewerber den Miteigentumsbewerbern (`WEG.NutzflaecheNutzwert.antragsrecht`, sonst wie dort).

    @key p47/t1/satz1 -/
def antragsrecht47 (f : Fall9) (alleineigentuemer miteigentumsbewerber alleBetroffenenGemeinsam : Bool) : Antragsrecht :=
  antragsrecht f ⟨alleineigentuemer, miteigentumsbewerber, alleBetroffenenGemeinsam⟩

/-- Alleineigentümer oder Miteigentumsbewerber; sonst niemand. -/
theorem antragsrecht47_beispiele :
    antragsrecht47 .z2 true false false = .zulaessig ∧ antragsrecht47 .z2 false true false = .zulaessig ∧
    antragsrecht47 .z2 false false true = .nichtGeregelt ∧ antragsrecht47 .z5 true true false = .ausgeschlossen := by decide

/-- § 47 Satz 2: Ist der Antrag am Tag `heute` rechtzeitig? Die Jahresfrist des § 10 Abs 2 läuft vor dem Fremderwerb jedenfalls nicht. Ohne
    Fremderwerb also rechtzeitig; liegt das Ereignis des § 10 nach dem Erwerb, gilt § 10 (`WEG.NutzflaecheNutzwert.antragsfrist`); liegt es davor,
    ist bis zum Jahr ab Erwerb rechtzeitig, danach nur mit der Lesart `beginntMitErwerb` verspätet, sonst offen. Ist das Ereignis unbekannt, ist
    bis zum Jahr ab Erwerb rechtzeitig (die Frist beginnt nicht früher), danach offen. Bei unentschiedenem Naheverhältnis ja, soweit es auch mit
    dem Erwerb als Beginn ja ist. Die Fälle Z 1 und Z 5 sind wie nach § 10 unbefristet.

    @key p47/t1/satz2 -/
def antragsfrist47 (k : Fristkalender) (f : Fall9) (bewerber : Bool) (e : Ereignisse10) (erwerb : Option Erwerb) (heute : Datum)
    (beginntMitErwerb : Wertung := .offen) : Wertung :=
  let frist := antragsfrist k f bewerber e
  let alt := rechtzeitigBeantragt frist heute
  let abErwerb (d : Datum) : Wertung :=
    let jahr := (jahresfrist k d).rechtzeitig (Datum.toTag heute)
    match frist with
    | .unbefristet => .ja
    | .offen => if jahr = .ja then .ja else .offen
    | .endet ende =>
      if ende.spaet < (jahresfrist k d).frueh then
        if jahr = .ja then .ja else if beginntMitErwerb = .ja then jahr else .offen
      else alt
  match fristbeginn46 erwerb with
  | .nochNicht => .ja
  | .offen d => if abErwerb d = .ja then .ja else .offen
  | .ab d => abErwerb d

/-- Rechtskraft am 1. 3. 2026. Ohne Fremderwerb bleibt jeder Antrag rechtzeitig; Erwerb 1. 6. 2026: bis 1. 6. 2027 ja, danach offen oder mit Lesart
    nein; Erwerb 1. 2. 2026 (vor der Rechtskraft): § 10 gilt, nein nach dem 1. 3. 2027; Z 1 unbefristet. -/
theorem antragsfrist47_beispiele :
    let e : Ereignisse10 := ⟨some ⟨2026, 3, 1⟩, none, none, none⟩
    let fremd (d : Datum) : Option Erwerb := some ⟨d, true, .nein, .nein⟩
    antragsfrist47 kalender2026 .z2 false e none ⟨2030, 1, 1⟩ = .ja ∧
    antragsfrist47 kalender2026 .z2 false e (fremd ⟨2026, 6, 1⟩) ⟨2027, 6, 1⟩ = .ja ∧
    antragsfrist47 kalender2026 .z2 false e (fremd ⟨2026, 6, 1⟩) ⟨2027, 6, 2⟩ = .offen ∧
    antragsfrist47 kalender2026 .z2 false e (fremd ⟨2026, 6, 1⟩) ⟨2027, 6, 2⟩ .ja = .nein ∧
    antragsfrist47 kalender2026 .z2 false e (fremd ⟨2026, 2, 1⟩) ⟨2027, 3, 1⟩ = .ja ∧
    antragsfrist47 kalender2026 .z2 false e (fremd ⟨2026, 2, 1⟩) ⟨2027, 3, 2⟩ = .nein ∧
    antragsfrist47 kalender2026 .z2 false e (fremd ⟨2026, 3, 1⟩) ⟨2027, 3, 2⟩ = .nein ∧
    antragsfrist47 kalender2026 .z1 false e (fremd ⟨2026, 2, 1⟩) ⟨2030, 3, 2⟩ = .ja ∧
    antragsfrist47 kalender2026 .z2 false e (some ⟨⟨2026, 2, 1⟩, true, .offen, .nein⟩) ⟨2027, 3, 1⟩ = .ja ∧
    antragsfrist47 kalender2026 .z2 false e (some ⟨⟨2026, 2, 1⟩, true, .offen, .nein⟩) ⟨2027, 3, 2⟩ = .offen ∧
    antragsfrist47 kalender2026 .z3 false e (fremd ⟨2026, 2, 1⟩) ⟨2027, 3, 2⟩ = .offen ∧
    antragsfrist47 kalender2026 .z3 false e (fremd ⟨2026, 6, 1⟩) ⟨2026, 1, 1⟩ = .ja ∧
    antragsfrist47 kalender2026 .z3 false e (fremd ⟨2026, 6, 1⟩) ⟨2027, 6, 1⟩ = .ja ∧
    antragsfrist47 kalender2026 .z3 false e (fremd ⟨2026, 6, 1⟩) ⟨2027, 6, 2⟩ = .offen ∧
    antragsfrist47 kalender2026 .z3 false e (some ⟨⟨2026, 6, 1⟩, true, .offen, .nein⟩) ⟨2027, 6, 1⟩ = .ja ∧
    antragsfrist47 kalender2026 .z3 false e (some ⟨⟨2026, 6, 1⟩, true, .offen, .nein⟩) ⟨2027, 6, 2⟩ = .offen := by decide +kernel

/-! ## § 48: nicht anwendbare Regelungen -/

/-- Ergebnis nach § 48. -/
inductive Ausgang48 where
  /-- Gilt nicht (in der Aufzählung). -/
  | giltNicht
  /-- Ausdrücklich von der Nichtanwendung ausgenommen. -/
  | ausgenommen
  /-- Nicht genannt; die Aufzählung ist nicht abschließend (‚insbesondere‘). -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 48: nach Paragraphen. Der 4. Abschnitt sind die §§ 13 bis 15, der 6. die §§ 18 bis 27, der 7. die §§ 28 bis 34 (Gliederung des Gesetzes).
    `nutzwertFestsetzung` sagt, ob es um die Regelungen über die Nutzwertfestsetzung im § 52 geht (Z 6).

    @key p48/t1/satz1
    @key p48/z1
    @key p48/z2
    @key p48/z3
    @key p48/z4
    @key p48/z5
    @key p48/z6 -/
def regelung48 (paragraph : Nat) (nutzwertFestsetzung : Bool) : Ausgang48 :=
  if paragraph = 4 ∨ (13 ≤ paragraph ∧ paragraph ≤ 15) ∨ (18 ≤ paragraph ∧ paragraph ≤ 34) ∨ paragraph = 36 then .giltNicht
  else if paragraph = 52 then (if nutzwertFestsetzung then .ausgenommen else .giltNicht)
  else .nichtGenannt

/-- Grenzen der Abschnitte; § 52 nur ohne Nutzwertfestsetzung. -/
theorem abschnitt48_beispiele :
    regelung48 4 false = .giltNicht ∧ regelung48 12 false = .nichtGenannt ∧ regelung48 13 false = .giltNicht ∧
    regelung48 15 false = .giltNicht ∧ regelung48 16 false = .nichtGenannt ∧ regelung48 17 false = .nichtGenannt ∧
    regelung48 18 false = .giltNicht ∧ regelung48 34 false = .giltNicht ∧ regelung48 35 false = .nichtGenannt ∧
    regelung48 36 false = .giltNicht ∧ regelung48 37 false = .nichtGenannt ∧
    regelung48 52 false = .giltNicht ∧ regelung48 52 true = .ausgenommen := by decide

/-! ## § 49: Unwirksamkeit von Festlegungen -/

/-- Die Angelegenheiten der Z 1 bis 15 des § 49 Abs 1. -/
inductive Angelegenheit49 where
  | benuetzungsregelung | gemeinschaftsordnung | ruecklage | versicherung | hausordnung | vermietungAllgemeinerTeile | verwalterbestellung
  | darlehen | schluesselUndEinheiten | verbrauchsabrechnung | energiekosten | ertraegnisse | rechnungslegung | abrechnungsperiode | ueberschuesse
  deriving DecidableEq, Repr

/-- Die Wirkung einer Festlegung. -/
inductive Wirkung49 where
  /-- Unwirksam. -/
  | unwirksam
  /-- § 49 ordnet nichts an (nicht genannt oder nicht über die Dauer hinausreichend). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 49 Abs 1: Festlegungen des Alleineigentümers, gleich auf welche Weise getroffen, über die genannten Angelegenheiten sind unwirksam, soweit sie
    über die Dauer des vorläufigen Wohnungseigentums hinausreichen. `angelegenheit = none` heißt: keine der genannten.

    @key p49/abs1/satz1
    @key p49/abs1/z1
    @key p49/abs1/z2
    @key p49/abs1/z3
    @key p49/abs1/z4
    @key p49/abs1/z5
    @key p49/abs1/z6
    @key p49/abs1/z7
    @key p49/abs1/z8
    @key p49/abs1/z9
    @key p49/abs1/z10
    @key p49/abs1/z11
    @key p49/abs1/z12
    @key p49/abs1/z13
    @key p49/abs1/z14
    @key p49/abs1/z15 -/
def festlegung49 (angelegenheit : Option Angelegenheit49) (ueberDieDauerHinaus : Bool) : Wirkung49 :=
  if angelegenheit.isSome && ueberDieDauerHinaus then .unwirksam else .nichtGeregelt

/-- Nur die hinausreichende Festlegung einer genannten Angelegenheit ist unwirksam. -/
theorem unwirksam49_beispiele :
    festlegung49 (some .hausordnung) true = .unwirksam ∧ festlegung49 (some .hausordnung) false = .nichtGeregelt ∧
    festlegung49 none true = .nichtGeregelt ∧ festlegung49 (some .ueberschuesse) true = .unwirksam := by decide

/-- § 49 Abs 1 Satz 1 aE: ‚insbesondere‘ mit der Rechtsfolge, dass Miteigentumsbewerber und spätere Wohnungseigentümer nicht gebunden sind. Für andere
    sagt der Halbsatz nichts.

    @key p49/abs1/satz1 -/
def gebunden49 (w : Wirkung49) (bewerberOderSpaetererEigentuemer : Bool) : Wertung :=
  if w = .unwirksam ∧ bewerberOderSpaetererEigentuemer then .nein else .offen

/-- Nur die genannten Personen sind ausdrücklich nicht gebunden. -/
theorem gebunden49_beispiele :
    gebunden49 .unwirksam true = .nein ∧ gebunden49 .unwirksam false = .offen ∧ gebunden49 .nichtGeregelt true = .offen := by decide

/-- § 49 Abs 2: Gilt Abs 1 auch für Festlegungen der Eigentümergemeinschaft? Ja, wenn sie nur aus dem Organisator und einer mit ihm verbundenen Person
    besteht (`verbunden`: je weiterem Mitglied das Naheverhältnis). Ein nicht verbundenes Mitglied: nein. Mehrere verbundene: offen. Ohne Organisator
    oder ohne weiteres Mitglied: nein.

    @key p49/abs2 -/
def abs2Anwendbar (organisatorDabei : Bool) (verbunden : List Wertung) : Wertung :=
  if !organisatorDabei then .nein
  else
    match verbunden with
    | [] => .nein
    | [w] => w
    | ws => if ws.any (· == .nein) then .nein else .offen

/-- Eine verbundene Person: ja; zwei: offen; ein Fremder: nein. -/
theorem abs249_beispiele :
    abs2Anwendbar true [.ja] = .ja ∧ abs2Anwendbar true [.offen] = .offen ∧ abs2Anwendbar true [.nein] = .nein ∧
    abs2Anwendbar true [.ja, .ja] = .offen ∧ abs2Anwendbar true [.ja, .nein] = .nein ∧ abs2Anwendbar true [] = .nein ∧
    abs2Anwendbar false [.ja] = .nein := by decide

/-- § 49 Abs 2: Die Wirkung einer Festlegung der Eigentümergemeinschaft: Gilt Abs 1 entsprechend, wie dort; steht das nicht fest, offen (`none`),
    sonst nicht geregelt.

    @key p49/abs2 -/
def gemeinschaftFestlegung49 (angelegenheit : Option Angelegenheit49) (ueberDieDauerHinaus organisatorDabei : Bool) (verbunden : List Wertung) :
    Option Wirkung49 :=
  match abs2Anwendbar organisatorDabei verbunden with
  | .ja => some (festlegung49 angelegenheit ueberDieDauerHinaus)
  | .nein => some .nichtGeregelt
  | .offen => if festlegung49 angelegenheit ueberDieDauerHinaus = .nichtGeregelt then some .nichtGeregelt else none

/-- Mit verbundener Person unwirksam; bei offener Verbundenheit offen, außer es wäre ohnehin nichts geregelt. -/
theorem gemeinschaft49_beispiele :
    gemeinschaftFestlegung49 (some .ruecklage) true true [.ja] = some .unwirksam ∧
    gemeinschaftFestlegung49 (some .ruecklage) true true [.nein] = some .nichtGeregelt ∧
    gemeinschaftFestlegung49 (some .ruecklage) true true [.offen] = none ∧
    gemeinschaftFestlegung49 (some .ruecklage) false true [.offen] = some .nichtGeregelt := by decide

/-! ## § 50: Rechte der Miteigentumsbewerber -/

/-- § 50: Kommen die im Abschnitt `abschnitt` den Wohnungseigentumsbewerbern eingeräumten Rechte bei vorläufigem Wohnungseigentum den
    Miteigentumsbewerbern zu? Für den 9. und 11. Abschnitt ja; zu anderen sagt § 50 nichts.

    @key p50/t1/satz1
    @key p50/t1/satz2 -/
def rechte50 (abschnitt : Nat) : Wertung := if abschnitt = 9 ∨ abschnitt = 11 then .ja else .offen

/-- Nur die beiden Abschnitte. -/
theorem rechte50_beispiele : rechte50 9 = .ja ∧ rechte50 11 = .ja ∧ rechte50 10 = .offen ∧ rechte50 8 = .offen ∧ rechte50 12 = .offen := by
  decide

/-- § 50 mit § 44 (9. Abschnitt): Wer die Köpfe zählt: bei vorläufigem Wohnungseigentum die Miteigentumsbewerber, sonst die
    Wohnungseigentumsbewerber. -/
def koepfe50 (vorlaeufig : Bool) (wohnungseigentumsbewerber miteigentumsbewerber : Nat) : Nat :=
  if vorlaeufig then miteigentumsbewerber else wohnungseigentumsbewerber

/-- § 44 bei vorläufigem Wohnungseigentum: Die Durchführung ist genau dann entschieden, wenn die Mehrheit der Miteigentumsbewerber nach Köpfen dafür
    ist (in einer der drei Lagen, bei möglichen Stimmzahlen). -/
theorem bewerber44_vorlaeufig (l : Lage41) (w m ja nein : Nat) (hl : l ≠ .keine) (h : ja + nein ≤ m) :
    FortsetzungBaufuehrungInsolvenz.entscheidung44 l (koepfe50 true w m) ja nein = .durchfuehrung ↔
      BewerberGrundbuch.mehrheit41 l m ja = .ja :=
  FortsetzungBaufuehrungInsolvenz.entscheidung44_wie_mehrheit41 l m ja nein hl h

/-- Ohne vorläufiges Wohnungseigentum zählen die Wohnungseigentumsbewerber. -/
theorem koepfe50_beispiele : koepfe50 true 7 3 = 3 ∧ koepfe50 false 7 3 = 7 := by decide

end AustrianLawLean.WEG.VorlaeufigesWohnungseigentum
