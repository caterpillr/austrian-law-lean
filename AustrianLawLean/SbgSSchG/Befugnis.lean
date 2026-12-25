import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Schischulgesetz: Wer Schi- und Snowboardunterricht geben darf (§§ 2, 3, 3a, 4)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10001085. Dokumentnummern: § 2
`LSB40015416` (ab 31. 12. 2013), § 3 `LSB40021497` (ab 1. 12. 2018), § 3a `LSB40009577` (ab 1. 7. 2008), § 4 `LSB40021498`
und § 4a `LSB40021499` (ab 1. 12. 2018).

* **§ 2 Abs 3 SSchG:** „Die Erteilung von Schiunterricht und die Tätigkeit als Schibegleiter erfolgen erwerbsmäßig, wenn sie gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils, gleichgültig für welche Zwecke dieser bestimmt ist, ausgeübt werden.“
* **§ 3 Abs 1 SSchG:** „Schiunterricht darf erwerbsmäßig nur auf Grund einer Schischulbewilligung gemäß § 6 erteilt werden.“
* **§ 3 Abs 2 lit d SSchG:** „durch österreichische Jugendorganisationen oder Jugendorganisationen aus EU- bzw EWR-Staaten oder aus der Schweiz für deren Mitglieder bis zum vollendeten 19. Lebensjahr;“
* **§ 3 Abs 3 SSchG:** „Der beabsichtigte Schiunterricht gemäß Abs 2 lit f ist jährlich vor seiner Vornahme der Schischulbehörde schriftlich anzuzeigen.“ Die erste Anzeige hat „spätestens vier Wochen vor Beginn des Schiunterrichts zu erfolgen“.
* **§ 3a Abs 4 SSchG:** „Snowboardunterricht darf erwerbsmäßig nur aufgrund einer Schischulbewilligung (§ 6) oder aufgrund einer Snowboardschulbewilligung erteilt werden.“

## Geltungsbeginn

`befugnis` gibt für einen Tag vor dem 1. Dezember 2018 (Fassung der §§ 3, 4, 4a; § 37 Abs 9) `none` aus: Die früheren Fassungen
sind nicht gelesen. Die Ausnahmen gelten nach § 3a Abs 4 auch für den Snowboardunterricht.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche zu § 3 bei Vwgh, Vfgh und Lvwg; Suchworte ‚Schischulgesetz‘, ‚Schischulbewilligung‘,
‚Snowboardschulgesetz‘): keine Entscheidung zu den Ausnahmen des § 3 Abs 2 gefunden.

## Befunde

* **Die Altersgrenze der Jugendorganisation liegt am 19. Geburtstag (`sbg_jugend_grenze`):** Am Tag davor ist das Mitglied noch
  erfasst, am Geburtstag nicht mehr. **Lesart:** ‚bis zum vollendeten 19. Lebensjahr‘ wird mit dem Beginn des Geburtstags
  gerechnet (§ 903 ABGB). Die Grenze ist eng: Mitglieder, die älter sind, brauchen eine andere Grundlage.
* **Die erste Anzeige nach lit f liegt vier Wochen vor dem Beginn (`sbg_anzeige_grenze`):** Am 28. Tag davor ist sie
  rechtzeitig, am Tag danach nicht. Fällt dieser Tag auf einen freien Tag, ist eine Anzeige zwischen dem vorangehenden Werktag
  und dem Tag selbst `offen` (**Lesart**: Rückwärtsfrist, die der Text nicht verschiebt).
* **Außerhalb der Piste genügt die Ausnahme nicht (`sbg_begleiter_ausserhalb_piste`):** Wer als Schibegleiter auf eine Ausnahme
  des § 3 Abs 2 gestützt außerhalb des Nahbereiches einer markierten Piste führt, braucht eine dem Schiführer vergleichbare
  Befähigung (§ 4 Abs 2).

## Nicht modelliert

* § 3 Abs 4 (§§ 13 Abs 3 und 4, 14 gelten sinngemäß, siehe `SbgSSchG.Betrieb`), Abs 5 (Bergführer), die Nachweise zur Anzeige
  (Abs 3 lit a bis d), die Vereinbarkeit mit Unionsrecht.
* Bei lit b: ob ein Kurs ein Schikurs einer Schule ist; ob eine ausländische Schule vergleichbar ist.
* § 3 Abs 2 lit f Z 2: ob die Tätigkeit in der Dienstleistungsfreiheit oder in vergleichbarem Rahmen erfolgt (Wertung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 3a, 4, 4a Salzburger Schischulgesetz (Befugnis, Ausnahmen, Schi- und Snowboardbegleiter) | `sbg_jugend_grenze`, `sbg_anzeige_grenze`, `sbg_begleiter_ausserhalb_piste`

namespace AustrianLawLean.SbgSSchG.Befugnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der modellierten Fassung der §§ 3, 4, 4a. -/
def fassungSeit : Datum := ⟨2018, 12, 1⟩

/-- § 2 Abs 3: erwerbsmäßig ist gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils. -/
def erwerbsmaessig (entgelt vorteil : Bool) : Bool := entgelt || vorteil

/-- § 3 Abs 2 lit d: Ein Mitglied ist „bis zum vollendeten 19. Lebensjahr“ erfasst (Lesart: nicht mehr ab dem 19. Geburtstag). -/
def unterNeunzehn (geburt tag : Datum) : Bool :=
  !AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geburt tag 19

/-- § 3 Abs 3: Die erstmalige Anzeige ist spätestens vier Wochen (28 Tage) vor Beginn zu erstatten. Rückwärtsfrist: Fällt der
    28. Tag davor auf einen freien Tag, ist der Zeitraum ab dem vorangehenden Werktag eine offene Lesart. -/
def anzeigeRechtzeitig (kalender : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (tag beginn : Datum) : Wertung :=
  let letzter := beginn.toTag - 28
  AustrianLawLean.Grundlagen.Fristende.Ende.rechtzeitig
    (AustrianLawLean.Grundlagen.Fristende.Ende.aus
      (AustrianLawLean.Grundlagen.Fristende.vorangehenderTagAvg kalender letzter) letzter) tag.toTag

/-- Die Fälle des § 3 Abs 2, in denen keine Schischulbewilligung nötig ist, mit ihren Voraussetzungen. -/
inductive Ausnahme where
  /-- lit a: im Auftrag von Bundes- oder Landesbehörden. -/
  | behoerdenauftrag
  /-- lit b: Schikurs einer Schule (oder Ausbildungslehrgang für ihre Lehrkräfte): Lehrkraft ist ständiges Mitglied des
      Lehrkörpers oder, wenn keine solche zur Verfügung steht, nach dem Recht des Staates befähigt. -/
  | schulkurs (staendigesMitglied keineVerfuegbar befaehigt : Bool)
  /-- lit c: Hochschülerschaft (oder vergleichbare Einrichtung) für Studierende. -/
  | hochschuelerschaft (studierende : Bool)
  /-- lit d: Jugendorganisation für ihre Mitglieder bis zum vollendeten 19. Lebensjahr. -/
  | jugendorganisation (mitglied : Bool) (geburt : Datum)
  /-- lit e: Sport- oder alpiner Verein ohne Erwerbszweck, im Rahmen des satzungsmäßigen Zwecks, mit Z 1 bis 5. -/
  | verein (ohneErwerbszweck satzungsmaessig nurMitglieder : Bool) (qualifiziert : Wertung)
      (entgeltNurAuslagen mitgliedschaftUnabhaengig : Bool) (umgehung : Wertung)
  /-- lit f mit Abs 3: Dienstleister aus EU/EWR/Schweiz oder anderem Bundesland. -/
  | dienstleister (niedergelassen dienstleistungsfreiheit : Bool) (qualifikation : Wertung) (angezeigt : Wertung)
  /-- lit g: Trainingskurse von Schinationalmannschaften oder Schikadern. -/
  | trainingskurs
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Sind die Voraussetzungen der gewählten Ausnahme erfüllt? `qualifikation` bei lit f ist die Ausbildung auf dem Niveau
    des staatlich geprüften Schilehrers oder die Leitung durch einen solchen vor Ort (Z 3); `angezeigt` die vollständige Anzeige
    nach Abs 3. -/
def ausnahmeErfuellt (tag : Datum) : Ausnahme → Wertung
  | .behoerdenauftrag => ja
  | .schulkurs mitglied keine befaehigt => ofBool (mitglied || (keine && befaehigt))
  | .hochschuelerschaft s => ofBool s
  | .jugendorganisation mitglied geburt => ofBool (mitglied && unterNeunzehn geburt tag)
  | .verein ohne satzung nur qual auslagen unabh umgehung =>
      und (ofBool (ohne && satzung && nur && auslagen && unabh)) (und qual (nicht umgehung))
  | .dienstleister nieder freiheit qual anzeige => und (ofBool (nieder && freiheit)) (und qual anzeige)
  | .trainingskurs => ja

/-- Womit jemand erwerbsmäßig unterrichtet. -/
inductive Grundlage where
  /-- Schischulbewilligung nach § 6. -/
  | schischulbewilligung
  /-- Snowboardschulbewilligung nach § 15a. -/
  | snowboardschulbewilligung
  /-- Ausnahme nach § 3 Abs 2 (für Snowboard sinngemäß, § 3a Abs 4). -/
  | ausnahme (a : Ausnahme)
  /-- Keine Grundlage. -/
  | keine
  deriving DecidableEq, Repr

/-- Die beiden Unterrichtsarten. -/
inductive Sportart where
  | schi
  | snowboard
  deriving DecidableEq, Repr

/-- §§ 2, 3, 3a: Darf der Unterricht erteilt werden? `none`: Tag vor der modellierten Fassung. Nicht erwerbsmäßiger Unterricht
    unterliegt dem Gesetz nicht (§ 1), daher `ja`. Die Snowboardschulbewilligung genügt nicht für Schiunterricht allein
    (§ 15a Abs 1 verlangt dafür die Befugnis als Schilehrer; hier nicht geprüft, `offen`). -/
def befugnis (tag : Datum) (sport : Sportart) (entgelt vorteil : Bool) (g : Grundlage) : Option Wertung :=
  if Datum.lt tag fassungSeit then none
  else if !erwerbsmaessig entgelt vorteil then some ja
  else some <| match g with
    | .schischulbewilligung => ja
    | .snowboardschulbewilligung => if sport = .snowboard then ja else offen
    | .ausnahme a => ausnahmeErfuellt tag a
    | .keine => nein

/-- § 4 Abs 1 bis 3 und § 4a: Die Tätigkeit als Schi- oder Snowboardbegleiter. Bewilligung (§§ 22, 26a) oder Bergführerbewilligung
    genügen; die Ausnahmen des § 3 Abs 2 gelten sinngemäß, außerhalb des Nahbereiches einer markierten Piste aber nur mit einer
    dem Schiführer vergleichbaren Befähigung. -/
def begleiterBefugnis (tag : Datum) (entgelt vorteil bewilligung bergfuehrer : Bool) (a : Option Ausnahme)
    (nahePiste : Bool) (schifuehrerVergleichbar : Wertung) : Option Wertung :=
  if Datum.lt tag fassungSeit then none
  else if !erwerbsmaessig entgelt vorteil then some ja
  else if bewilligung || bergfuehrer then some ja
  else some <| match a with
    | none => nein
    | some a => und (ausnahmeErfuellt tag a) (oder (ofBool nahePiste) schifuehrerVergleichbar)

/-! ## Sätze und Beispiele -/

/-- § 3 Abs 2 lit d: am Tag vor dem 19. Geburtstag erfasst, am Geburtstag nicht. -/
theorem sbg_jugend_grenze :
    ausnahmeErfuellt ⟨2026, 1, 14⟩ (.jugendorganisation true ⟨2007, 1, 15⟩) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 15⟩ (.jugendorganisation true ⟨2007, 1, 15⟩) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 14⟩ (.jugendorganisation false ⟨2007, 1, 15⟩) = nein := by
  decide +kernel

/-- § 3 Abs 3: Beginn 19. Jänner 2027 (Dienstag); der 28. Tag davor ist Dienstag, der 22. Dezember 2026: an ihm rechtzeitig,
    am Tag danach nicht. Beginn 23. Jänner 2027: der 28. Tag davor ist Samstag, der 26. Dezember: eine Anzeige nach dem
    Mittwoch, 23. Dezember, ist `offen`. -/
theorem sbg_anzeige_grenze :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender
    anzeigeRechtzeitig k ⟨2026, 12, 22⟩ ⟨2027, 1, 19⟩ = ja ∧
    anzeigeRechtzeitig k ⟨2026, 12, 23⟩ ⟨2027, 1, 19⟩ = nein ∧
    anzeigeRechtzeitig k ⟨2026, 12, 23⟩ ⟨2027, 1, 23⟩ = ja ∧
    anzeigeRechtzeitig k ⟨2026, 12, 26⟩ ⟨2027, 1, 23⟩ = offen ∧
    anzeigeRechtzeitig k ⟨2026, 12, 27⟩ ⟨2027, 1, 23⟩ = nein := by
  decide +kernel

/-- § 4 Abs 2: Die Ausnahme genügt auf der Piste, außerhalb nur mit vergleichbarer Befähigung; eine Bewilligung genügt überall. -/
theorem sbg_begleiter_ausserhalb_piste :
    begleiterBefugnis ⟨2026, 1, 1⟩ true false false false (some .trainingskurs) true nein = some ja ∧
    begleiterBefugnis ⟨2026, 1, 1⟩ true false false false (some .trainingskurs) false nein = some nein ∧
    begleiterBefugnis ⟨2026, 1, 1⟩ true false false false (some .trainingskurs) false ja = some ja ∧
    begleiterBefugnis ⟨2026, 1, 1⟩ true false true false none false nein = some ja ∧
    begleiterBefugnis ⟨2026, 1, 1⟩ true false false true none false nein = some ja ∧
    begleiterBefugnis ⟨2026, 1, 1⟩ true false false false none true ja = some nein := by
  decide

/-- Erwerbsmäßigkeit: Entgelt oder sonstiger Vorteil (§ 2 Abs 3); ohne beides unterliegt der Unterricht dem Gesetz nicht. -/
theorem sbg_erwerbsmaessig_beispiele :
    befugnis ⟨2026, 1, 1⟩ .schi false false .keine = some ja ∧
    befugnis ⟨2026, 1, 1⟩ .schi false true .keine = some nein ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false .schischulbewilligung = some ja ∧
    befugnis ⟨2026, 1, 1⟩ .snowboard true false .snowboardschulbewilligung = some ja ∧
    befugnis ⟨2026, 1, 1⟩ .schi true false .snowboardschulbewilligung = some offen ∧
    befugnis ⟨2018, 11, 30⟩ .schi true false .keine = none ∧
    befugnis ⟨2018, 12, 1⟩ .schi true false .keine = some nein := by
  decide

/-- § 3 Abs 2 lit b und e: Ersatzlehrkraft nur, wenn keine ständige zur Verfügung steht; Verein nur ohne Umgehungszweck. -/
theorem sbg_ausnahme_beispiele :
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.schulkurs true false false) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.schulkurs false false true) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.schulkurs false true true) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.verein true true true ja true true nein) = ja ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.verein true true true ja false true nein) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.verein true true true ja true true offen) = offen ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.dienstleister true true ja nein) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ (.hochschuelerschaft false) = nein ∧
    ausnahmeErfuellt ⟨2026, 1, 1⟩ .behoerdenauftrag = ja := by
  decide

end AustrianLawLean.SbgSSchG.Befugnis
