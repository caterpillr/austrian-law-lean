import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte: Erfordernisse nach der Definitivstellung, Wiederaufnahme, Entlassung und Dienstzeugnis (§§ 12, 16, 22, 22a BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: § 12 (`NOR40274161`), § 16 (`NOR12111197`), § 22 (`NOR12107851`), § 22a (`NOR40159634`).
Eine kundgemachte künftige Fassung gibt es nicht.

Personenkreis: Beamtinnen und Beamte des Bundes (§ 1); bei § 16 Beamte des Ruhestandes. Vertragsbedienstete, Landes-
und Gemeindebeamte und Richter fallen nicht darunter.

Zitate:
* **§ 12 Abs 2 BDG:** „Die besonderen Ernennungs- und die Definitivstellungserfordernisse gelten als erfüllt, wenn der
  definitive Beamte auf eine andere Planstelle jener Verwendungsgruppe ernannt werden soll, der er bereits angehört,
  und wenn“ … „die Eignung für die neue Verwendung in einer sechsmonatigen Probeverwendung nachgewiesen wurde.“
* **§ 12 Abs 5 Schlussteil BDG:** „innerhalb von zwei Jahren zu erbringen. Wird die Auflage innerhalb dieser Frist nicht
  erfüllt, ist der Beamte ohne seine Zustimmung auf eine Planstelle seiner früheren Verwendungsgruppe zu ernennen. Aus
  berücksichtigungswürdigen Gründen kann die Frist bis zu zweimal erstreckt werden.“
* **§ 16 Abs 1 und 2 BDG:** „Der Beamte des Ruhestandes kann aus dienstlichen Gründen durch Ernennung wieder in den
  Dienststand aufgenommen werden, wenn er im Fall des § 14 Abs. 1 seine Dienstfähigkeit wieder erlangt hat. Ein
  Ansuchen des Beamten ist nicht erforderlich.“ „Die Wiederaufnahme ist nur zulässig, wenn der Beamte das
  60. Lebensjahr noch nicht vollendet hat und es wahrscheinlich ist, daß er noch durch mindestens fünf Jahre seine
  dienstlichen Aufgaben versehen kann.“
* **§ 16 Abs 3 BDG:** „Der Beamte hat den Dienst spätestens zwei Wochen nach Rechtskraft des Bescheides, mit dem die
  Wiederaufnahme in den Dienststand verfügt wird, anzutreten.“
* **§ 22 BDG:** „Der Beamte, über den zweimal aufeinanderfolgend die Feststellung getroffen worden ist, daß er den von
  ihm zu erwartenden Arbeitserfolg nicht aufgewiesen hat, ist mit Rechtskraft der zweiten Feststellung entlassen. Der
  Rechtskraft der Feststellung ist die Endgültigkeit des Beurteilungsergebnisses im Sinne des § 87 Abs. 2
  gleichzuhalten.“
* **§ 22a BDG:** „Beim Ausscheiden aus dem Dienstverhältnis ist der Beamtin oder dem Beamten ein schriftliches Zeugnis
  über die Dauer und die Art ihrer oder seiner Dienstleistung auszustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: §§ 22a. Zu §§ 12 (5 Treffer), 16 (5 Treffer) und 22 (12 Treffer, VwGH) wurden nur die Trefferlisten
gesehen; eine Aussage, die das Modell ändert, wurde dabei nicht geprüft.

**Wortlautfragen**
* § 12 Abs 5 sagt nicht, um wie viel jede Erstreckung die Frist verlängern darf; die verlängerte Frist ist Eingabe.
* § 16 Abs 1 knüpft die Dienstfähigkeit an „im Fall des § 14 Abs. 1“; für Beamte, die anders in den Ruhestand gekommen
  sind, verlangt der Wortlaut sie nicht.

## Befunde

* **Zwei negative Beurteilungen beenden das Dienstverhältnis (`bdg_entlassung_nur_zweimal_aufeinanderfolgend`):** Nur zwei
  unmittelbar aufeinanderfolgende, endgültige Feststellungen entlassen; eine positive dazwischen unterbricht.

**Annahmen:** Beim Dienstantritt nach § 16 Abs 3 wird neben dem rechnerischen Ende das nach § 33 Abs 2 AVG verschobene
ausgewiesen (dazwischen offen). Das 60. Lebensjahr gilt am 60. Geburtstag als vollendet.

**Mutation:** Die zwei Überlebenden sind gleichwertig (Vertauschung in einer Und-Wertung; Kalender der Fristfunktion, wo jedes Ergebnis außer `nein` zu `offen` wird).

## Nicht modelliert

@nicht-modelliert p12/abs1: die Definitivstellungserfordernisse stehen in der Anlage 1 (`AustrianLawLean.BDG.Anlage1Uebrige`, `definitivTabelle`); hier sind sie Eingabe
@nicht-modelliert p12/abs4: die Anrechnung im Fall des Ausschlusses steht im Ermessen der Dienstbehörde; das Modell sagt nichts über ihr Ausmaß
@nicht-modelliert p12/abs5/satz1: die Anmerkung des RIS zur Aufhebung des Abs 6 hat keinen Normtext
@nicht-modelliert p16/abs1/satz2: dass kein Ansuchen nötig ist, ändert keine Funktion; das Modell fragt nicht danach

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 16, 22, 22a BDG (Erfordernisse nach Definitivstellung, Wiederaufnahme, Entlassung, Dienstzeugnis) | `bdg_erfordernisse_beispiele`, `bdg_auflage_beispiele`, `bdg_wiederaufnahme_beispiele`, `bdg_entlassung_nur_zweimal_aufeinanderfolgend`, `bdg_zeugnis_beispiele`

namespace AustrianLawLean.BDG.Laufbahn

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Erfordernisse bei neuer Planstelle (§ 12 BDG) -/

/-- Die Erfordernisse, für die Abs 2 nach § 12 Abs 3 nicht gilt. -/
inductive Ausschluss where
  /-- Z 1: §§ 200b Abs 2 und 202 Abs 3, Anlage 1 Z 1.14, 1.15, 1.18, 12.14 bis 12.16, 21a.2 erster Satz oder
      Erfordernisse ohne Nachsicht. -/
  | besondereOhneNachsicht
  /-- Z 2: Erfordernisse für bestimmte Funktionsgruppen oder Dienstklassen. -/
  | funktionsgruppeOderDienstklasse
  /-- Z 3: Verbindung von Ausbildung und Verwendung nach Anlage 1. -/
  | ausbildungMitVerwendung
  /-- Z 4: Die Dienstbehörde hat dem definitiven Beamten vor Antritt nachweislich mitgeteilt, dass sie Abs 2
      ausschließt. -/
  | vorherMitgeteilt
  deriving DecidableEq, Repr

/-- § 12 Abs 2 und 3: Gelten die besonderen Ernennungs- und die Definitivstellungserfordernisse als erfüllt? Nur beim
    definitiven Beamten in dieselbe Verwendungsgruppe, wenn die Ernennung wegen geänderten Arbeitsumfangs, geänderter
    Arbeitsbedingungen oder Organisation nötig ist (`notwendig`) oder die Eignung in einer sechsmonatigen
    Probeverwendung nachgewiesen ist, und kein Ausschluss des Abs 3 vorliegt.

    @key p12/abs2/satz1, p12/abs2/z1, p12/abs2/z2, p12/abs3/satz1, p12/abs3/z1, p12/abs3/z2, p12/abs3/z3, p12/abs3/z4 -/
def erfordernisseGeltenAlsErfuellt (definitiv gleicheVerwendungsgruppe notwendig : Bool) (probeMonate : Nat)
    (eignungNachgewiesen : Bool) (ausschluss : Option Ausschluss) : Bool :=
  definitiv && gleicheVerwendungsgruppe && (notwendig || (decide (6 ≤ probeMonate) && eignungNachgewiesen))
    && ausschluss.isNone

/-- Beispiele: beide Wege, beide Seiten der sechs Monate und jede fehlende Bedingung. -/
theorem bdg_erfordernisse_beispiele :
    erfordernisseGeltenAlsErfuellt true true true 0 false none = true ∧
    erfordernisseGeltenAlsErfuellt true true false 6 true none = true ∧
    erfordernisseGeltenAlsErfuellt true true false 5 true none = false ∧
    erfordernisseGeltenAlsErfuellt true true false 6 false none = false ∧
    erfordernisseGeltenAlsErfuellt false true true 0 false none = false ∧
    erfordernisseGeltenAlsErfuellt true false true 0 false none = false ∧
    erfordernisseGeltenAlsErfuellt true true true 0 false (some .vorherMitgeteilt) = false := by
  decide

/-- Auf welchem Weg die Ernennungserfordernisse der höheren Gruppe erfüllt sind (§ 12 Abs 5 Z 1 bis 3). -/
inductive Weg where
  /-- Z 1: Reife- und Diplomprüfung, Reifeprüfung oder Berufsreifeprüfung (A 2 oder gleichwertig). -/
  | reifepruefung
  /-- Z 2: abgeschlossenes Hochschulstudium (A 1 oder gleichwertig). -/
  | hochschulstudium
  /-- Z 3: Jahre Verwendung im Dienst einer inländischen Gebietskörperschaft, mindestens Mittlerer Dienst (A 3). -/
  | verwendungsjahre (jahre : Nat)
  /-- Keiner der Wege. -/
  | keiner
  deriving DecidableEq, Repr

/-- Ist der Weg des § 12 Abs 5 erfüllt? -/
def Weg.erfuellt : Weg → Bool
  | .reifepruefung | .hochschulstudium => true
  | .verwendungsjahre n => decide (4 ≤ n)
  | .keiner => false

/-- § 12 Abs 5: Kann ein definitiver Beamter, der auf eine niedrigere Verwendungsgruppe ernannt ist, auf eine höhere
    unter Auflage ernannt werden? Nur bei erfülltem Weg (die Ernennung selbst steht im Ermessen).

    @key p12/abs5/z1, p12/abs5/z2, p12/abs5/z3, p12/abs5/s1/satz1 -/
def hoeherernennungMoeglich (definitiv niedrigerErnannt : Bool) (weg : Weg) : Bool :=
  definitiv && niedrigerErnannt && weg.erfuellt

/-- § 12 Abs 5 Schlussteil: Muss der Beamte zurück in die frühere Gruppe? Wenn die Auflage nicht erfüllt ist und die Frist
    (zwei Jahre ab der Ernennung oder das erstreckte Ende) vorbei ist.

    @key p12/abs5/s1/satz2 -/
def rueckernennungNoetig (erfuellt : Bool) (ernennung heute : Datum) (erstrecktBis : Option Datum) : Bool :=
  !erfuellt && lt (erstrecktBis.getD (plusJahre ernennung 2)) heute

/-- § 12 Abs 5: Kann die Frist nochmals erstreckt werden? Höchstens zweimal.

    @key p12/abs5/s1/satz3 -/
def erstreckungMoeglich (bisherigeErstreckungen : Nat) : Bool := decide (bisherigeErstreckungen < 2)

/-- Beispiele: beide Seiten der vier Jahre, der Frist und der zwei Erstreckungen. -/
theorem bdg_auflage_beispiele :
    hoeherernennungMoeglich true true (.verwendungsjahre 4) = true ∧
    hoeherernennungMoeglich true true (.verwendungsjahre 3) = false ∧
    hoeherernennungMoeglich true true .reifepruefung = true ∧ hoeherernennungMoeglich true true .hochschulstudium = true ∧
    hoeherernennungMoeglich true true .keiner = false ∧ hoeherernennungMoeglich false true .reifepruefung = false ∧
    hoeherernennungMoeglich true false .reifepruefung = false ∧
    rueckernennungNoetig false ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ none = false ∧
    rueckernennungNoetig false ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ none = true ∧
    rueckernennungNoetig true ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ none = false ∧
    rueckernennungNoetig false ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ (some ⟨2030, 3, 1⟩) = false ∧
    erstreckungMoeglich 0 = true ∧ erstreckungMoeglich 1 = true ∧ erstreckungMoeglich 2 = false := by
  decide

/-! ## Wiederaufnahme aus dem Ruhestand (§ 16 BDG) -/

/-- § 16 Abs 1 und 2: Ist die Wiederaufnahme zulässig? Das 60. Lebensjahr darf am Tag der Wiederaufnahme nicht
    vollendet sein; nach Ruhestand wegen Dienstunfähigkeit (§ 14 Abs 1) muss die Dienstfähigkeit wieder erlangt sein;
    es muss wahrscheinlich sein, dass die Person noch mindestens fünf Jahre Dienst leisten kann, und dienstliche Gründe
    müssen dafür sprechen (Wertungen). Auch dann steht die Wiederaufnahme im Ermessen („kann“).

    @key p16/abs1/satz1, p16/abs2 -/
def wiederaufnahmeZulaessig (geburt tag : Datum) (wegenDienstunfaehigkeit dienstfaehigWieder : Bool)
    (fuenfJahreWahrscheinlich dienstlicheGruende : Wertung) : Wertung :=
  if le ⟨geburt.jahr + 60, geburt.monat, geburt.tag⟩ tag then .nein
  else if wegenDienstunfaehigkeit && !dienstfaehigWieder then .nein
  else Wertung.und fuenfJahreWahrscheinlich dienstlicheGruende

/-- Beispiele (Geburt 10. Mai 1967): einen Tag vor dem 60. Geburtstag zulässig, am Geburtstag nicht; ohne
    Dienstfähigkeit nach § 14 nicht; ohne Wahrscheinlichkeit oder dienstliche Gründe nicht. -/
theorem bdg_wiederaufnahme_beispiele :
    wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 5, 9⟩ true true .ja .ja = .ja ∧
    wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 5, 10⟩ true true .ja .ja = .nein ∧
    wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 1, 1⟩ true false .ja .ja = .nein ∧
    wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 1, 1⟩ false false .ja .ja = .ja ∧
    wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 1, 1⟩ false false .nein .ja = .nein ∧
    wiederaufnahmeZulaessig ⟨1967, 5, 10⟩ ⟨2027, 1, 1⟩ false false .ja .offen = .offen := by
  decide

/-- § 16 Abs 3: Ist der Dienst rechtzeitig angetreten? Spätestens zwei Wochen (14 Tage) nach Rechtskraft des Bescheides;
    fällt das Ende auf einen freien Tag, ist bis zum nächsten Werktag offen.

    @key p16/abs3 -/
def dienstantrittRechtzeitig (rechtskraft tag : Datum) : Wertung :=
  let ende := plusTage rechtskraft 14
  if le tag ende then .ja
  else match (Fristende.Fristfunktion.handlung .avg33).ende (Fristende.argKalender .offen) (toTag ende) |>.rechtzeitig (toTag tag) with
    | .nein => .nein
    | _ => .offen

/-- Beispiele (Rechtskraft 5. März 2027: Ende Freitag 19. März; Rechtskraft 6. März: Ende Samstag 20. März). -/
theorem bdg_dienstantritt_beispiele :
    dienstantrittRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 3, 19⟩ = .ja ∧ dienstantrittRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 3, 20⟩ = .nein ∧
    dienstantrittRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = .offen ∧
    dienstantrittRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 23⟩ = .nein := by
  decide +kernel

/-! ## Entlassung wegen mangelnden Arbeitserfolgs (§ 22 BDG) -/

/-- Eine Leistungsfeststellung. -/
structure Feststellung where
  /-- Der zu erwartende Arbeitserfolg wurde nicht aufgewiesen. -/
  nichtAufgewiesen : Bool
  /-- Tag der Rechtskraft oder der Endgültigkeit (§ 87 Abs 2); `none`, solange sie fehlt. -/
  endgueltigAm : Option Datum
  deriving DecidableEq, Repr

/-- § 22: Mit welchem Tag ist die Person entlassen? Mit der Rechtskraft der zweiten von zwei unmittelbar aufeinander
    folgenden Feststellungen, dass der Arbeitserfolg nicht aufgewiesen wurde (beide endgültig). Die Liste ist zeitlich
    geordnet, die älteste zuerst. `none`: noch keine Entlassung nach § 22.

    @key p22/t1/satz1, p22/t1/satz2 -/
def entlassenAm : List Feststellung → Option Datum
  | a :: b :: rest =>
    match a.endgueltigAm, b.endgueltigAm with
    | some _, some t => if a.nichtAufgewiesen && b.nichtAufgewiesen then some t else entlassenAm (b :: rest)
    | _, _ => entlassenAm (b :: rest)
  | _ => none

/-- Befund: Zwei negative Feststellungen, zwischen denen eine positive liegt, entlassen nicht; erst zwei unmittelbar
    aufeinander folgende tun es, mit dem Tag der Endgültigkeit der zweiten. -/
theorem bdg_entlassung_nur_zweimal_aufeinanderfolgend :
    entlassenAm [⟨true, some ⟨2025, 2, 1⟩⟩, ⟨false, some ⟨2026, 2, 1⟩⟩, ⟨true, some ⟨2027, 2, 1⟩⟩] = none ∧
    entlassenAm [⟨false, some ⟨2025, 2, 1⟩⟩, ⟨true, some ⟨2026, 2, 1⟩⟩, ⟨true, some ⟨2027, 2, 1⟩⟩] = some ⟨2027, 2, 1⟩ ∧
    entlassenAm [⟨true, some ⟨2026, 2, 1⟩⟩, ⟨true, none⟩] = none ∧
    entlassenAm [⟨true, none⟩, ⟨true, some ⟨2027, 2, 1⟩⟩] = none ∧
    entlassenAm [⟨true, some ⟨2027, 2, 1⟩⟩] = none ∧ entlassenAm [] = none := by
  decide

/-! ## Dienstzeugnis (§ 22a BDG) -/

/-- Was das Dienstzeugnis nennen muss. -/
inductive Zeugnisangabe where
  /-- Dauer der Dienstleistung. -/
  | dauer
  /-- Art der Dienstleistung. -/
  | art
  deriving DecidableEq, Repr

/-- § 22a: Was fehlt am Dienstzeugnis beim Ausscheiden? Es muss schriftlich sein und Dauer und Art nennen; `none`, wenn
    gar kein schriftliches Zeugnis vorliegt.

    @key p22a/t1 -/
def fehlendeZeugnisangaben (schriftlich dauer art : Bool) : Option (List Zeugnisangabe) :=
  if !schriftlich then none
  else some ((if dauer then [] else [.dauer]) ++ (if art then [] else [.art]))

/-- Beispiele: ohne Schriftform kein Zeugnis; sonst die fehlenden Angaben. -/
theorem bdg_zeugnis_beispiele :
    fehlendeZeugnisangaben false true true = none ∧ fehlendeZeugnisangaben true true true = some [] ∧
    fehlendeZeugnisangaben true false true = some [.dauer] ∧ fehlendeZeugnisangaben true true false = some [.art] := by
  decide

end AustrianLawLean.BDG.Laufbahn
