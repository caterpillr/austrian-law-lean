import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Wohnbauförderungsgesetz: Kündigung, Einstellung und Rückforderung (§§ 6, 7, 7a, 12, 13, 13a, 17)

Fassung: RIS, Landesrecht Vorarlberg, Wohnbauförderungsgesetz (Gesetzesnummer 20000363), Fassung vom 24. Dezember 2026; die
Paragraphen gelten in dieser Fassung seit 11. April 2015, § 18 seit 1. Jänner 2018 (§ 18 Abs 3 lit c stand schon in der Vorfassung): § 6 (`LVB40004995`), § 7 (`LVB40004996`), § 7a (`LVB40004997`),
§ 12 (`LVB40005002`), § 13 (`LVB40005003`), § 13a (`LVB40005004`), § 17 (`LVB40005008`), § 18 (`LVB40033016`). Frühere Fassung des § 6 (`LVB40024359`,
Stichtag 1. Jänner 2015). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 6 Abs 1:** „Im Kreditvertrag ist zu vereinbaren, dass der Förderungskredit unter Einhaltung einer Frist von längstens sechs Monaten
  gekündigt wird, wenn“, unter anderem: „a) der Förderungswerber nach schriftlicher Mahnung trotz Gewährung einer angemessenen Frist ohne
  Vorliegen wichtiger Gründe seinen Zahlungen oder sonstigen Verpflichtungen aus dem Kreditvertrag nicht nachkommt“ und „g) der geförderte
  Wohnraum nicht innerhalb von sechs Monaten nach Einlangen der vollständigen Meldung der Vollendung des Bauvorhabens an die Baubehörde
  bezogen wird.“ Weiter: „Die Bestimmung der lit. f gilt nicht für Förderungen zur Errichtung von Mietwohnungen.“
* **§ 6 Abs 2:** „Der Kreditvertrag hat die Bestimmung zu enthalten, dass der Förderungskredit fristlos gekündigt wird, wenn die Förderung
  aufgrund unrichtiger Angaben erwirkt oder sonst wie erschlichen wurde.“
* **§ 7 Abs 1:** In der Zusage über Zuschüsse zum Schuldendienst ist festzulegen, dass diese „eingestellt und vom Eintritt des
  Einstellungsgrundes an zurückgefordert werden, wenn“ eine Lage der lit a bis d eintritt. **Abs 2:** „Die Zuschüsse sind jedenfalls
  einzustellen, wenn der geförderte Kredit zurückgezahlt ist.“
* **§ 7a:** Einmalzuschüsse sind zurückzufordern, wenn „a) in der Zusage festgelegte Verpflichtungen nicht erfüllt werden oder b) die Förderung
  aufgrund unrichtiger Angaben erwirkt oder sonst wie erschlichen wurde.“
* **§ 12:** „In den Kreditvertrag sind Bestimmungen über die Kündigung und Rückforderung des Förderungskredits aufzunehmen. Der § 6 gilt
  sinngemäß.“
* **§ 17:** Die Wohnbeihilfe wird eingestellt und vom Eintritt des Grundes an zurückgefordert, wenn „a) der Mietvertrag aufgelöst wird,
  b) keine oder zu geringe Mietzahlungen oder Kreditrückzahlungen geleistet werden, c) der geförderte Wohnraum nicht bestimmungsgemäß
  benützt wird, d) sich weitere Wohnungen in der Nutzung oder im Eigentum des Förderungswerbers oder eines Haushaltsmitglieds befinden,
  e) ein vertragliches Wohnrecht vorliegt, f) den sonstigen Verpflichtungen aus der Förderungszusage nicht nachgekommen wird, oder g) die
  Förderung aufgrund unrichtiger Angaben erwirkt oder sonst wie erschlichen wurde.“

## Geltungsbeginn

Die Paragraphen sagen, was Kreditvertrag und Zusage enthalten müssen; maßgeblich ist daher der Tag des Vertrags oder der Zusage
(`abschlussAm`). Vor dem 11. April 2015 antwortet das Modell mit `none`: § 6 sprach damals von Darlehen und gliederte die Gründe in zwei
Absätze mit vier und drei Gründen (Abs 1 lit a bis d, Abs 2 lit a bis c; fristlos in Abs 3) statt sieben in einem. Nach § 25 Abs 4 gelten für
Förderungen vor dem 1. Jänner 1989 die bisherigen Bestimmungen. `kuendigungsfristZulaessig` und `zuschussJedenfallsEinzustellen` nehmen keinen
Tag und geben nur die geltende Fassung wieder.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `ris.py judikatur` ‚Wohnbauförderungsgesetz Vorarlberg Kündigung Förderungskredit‘ (Justiz, Rechtssätze:
kein Treffer) und ‚Wohnbauförderungsgesetz Vorarlberg Kredit gekündigt‘ (Justiz, Entscheidungstexte: kein Treffer). Keine
Entscheidung zu diesen Paragraphen gefunden.

## Lesarten

* **Die Paragraphen verlangen den Inhalt des Vertrags, sie kündigen nicht selbst.** Ein „ja“ heißt: Der Vertrag muss diese Lage als Grund vorsehen.
* **„längstens sechs Monaten“** ist eine Höchstgrenze der im Vertrag vereinbarten Kündigungsfrist (Tirol und Kärnten verlangen „mindestens“).
* **Die Sechsmonatsfrist zum Beziehen** (§ 6 Abs 1 lit g) endet nach Monaten (§ 902 Abs 2 ABGB analog) und verschiebt ein Ende auf Samstag,
  Sonntag oder Feiertag nach der Zivilrechtsregel oder auch nicht; der Text sagt dazu nichts, daher ist das Ergebnis dazwischen `offen`.
* **Ausnahmen der Richtlinien und im Einzelfall** (§ 18 Abs 3 und 4) kann die Landesregierung zulassen. § 18 Abs 3 lit c: „bei der Förderung von
  Neubauten von einer Kündigung nach § 6 Abs. 1 lit e, wenn die Wohnung vermietet wird und im Sinne der Richtlinien als Mietwohnung förderbar wäre“;
  das Modell führt sie als Tatsache. Einzelfallausnahmen nach Abs 4 bildet es nicht ab.
* **§ 12 und § 13a verweisen „sinngemäß“** auf §§ 6 und 7a; das Modell wendet deren Gründe unverändert an.

## Befunde

* **In Vorarlberg ist eine Kündigungsfrist von mehr als sechs Monaten unzulässig** (`kuendigungsfrist_laengstens_sechs`); in Tirol und Kärnten
  (andere Module) sind sechs Monate die Untergrenze.
* **Die Pflicht, die bisherige Wohnung aufzugeben, ist bei der Förderung zur Errichtung von Mietwohnungen kein Kündigungsgrund** (`lit_f_nicht_bei_mietwohnungen`); den Ersterwerb nimmt der Text nicht aus.

## Nicht modelliert

* § 3, § 4 (Voraussetzungen; siehe `VbgWBFG.Foerderungswerber`), § 5 (Kreditbedingungen), § 8, § 14 (Endabrechnung und Auszahlung).
* § 18 Abs 4 (Einzelfallausnahmen zur Vermeidung sozialer Härten) und § 18 Abs 3 lit a, b, d, e (Ausnahmen von anderen Voraussetzungen).
* Die Rückzahlungsmodalitäten, Zinsen und Stundungen (§ 5, Richtlinien).
* § 20 Abs 2: Zustimmung der Landesregierung zur Eigentumsübertragung, solange Neubaukredite nicht zurückgezahlt sind.
* Frühere Fassungen vor dem 11. April 2015.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 7a, 12, 13, 13a, 17 Vbg. Wohnbauförderungsgesetz | `kreditklausel`, `wohnbeihilfeklausel`, `lit_f_nicht_bei_mietwohnungen`

namespace AustrianLawLean.VbgWBFG.Rueckforderung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-- Beginn der geltenden Fassung aller modellierten Paragraphen. -/
def fassung : Datum := ⟨2015, 4, 11⟩

/-- Was die Klausel nach dem Gesetz vorsehen muss. -/
inductive Klausel where
  /-- Kündigung mit höchstens sechs Monaten Frist. -/
  | kuendigungMitFrist
  /-- Fristlose Kündigung (§ 6 Abs 2). -/
  | fristlos
  /-- Einstellung und Rückforderung ab Eintritt des Grundes. -/
  | einstellungUndRueckforderung
  /-- Rückforderung (Einmalzuschuss). -/
  | rueckforderung
  /-- Das Gesetz verlangt für diese Lage keine Klausel. -/
  | keine
  /-- Offen: eine Wertung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Aus einer Wertung: `ja` verlangt die Klausel `k`. -/
def wenn (w : Wertung) (k : Klausel) : Klausel :=
  match w with
  | .ja => k
  | .nein => .keine
  | .offen => .offen

/-- Die Lagen eines Förderungskredits (§ 6). -/
inductive Kreditlage where
  /-- lit a: nach schriftlicher Mahnung und Frist nicht geleistet, ohne wichtige Gründe. -/
  | zahlung (schriftlichGemahnt angemesseneFrist : Bool) (wichtigeGruende : Wertung)
  /-- lit b: nicht bestimmungsgemäß verwendet. -/
  | zweckwidrig
  /-- lit c: Erhaltung unterlassen. -/
  | erhaltung
  /-- lit d: ohne Zustimmung umgewandelt, widmungswidrig verwendet, vereinigt, getrennt, erheblich wertmindernd verändert. -/
  | umbau (zustimmung : Bool)
  /-- lit e: zur Eigennutzung bestimmte Wohnung nicht vom Eigentümer, Ehegatten oder Partner oder Verwandten in gerader Linie benützt;
      `abwesendAusGrund`: vorübergehend aus Krankheit, Kur, Unterricht oder zwingenden beruflichen Gründen; `ausnahmeRichtlinie`: die Richtlinien
      nehmen nach § 18 Abs 3 lit c von der Kündigung aus (Wohnung vermietet und als Mietwohnung förderbar; nur bei Neubauförderung). -/
  | leerstand (abwesendAusGrund : Wertung) (ausnahmeRichtlinie : Bool)
  /-- lit f: Rechte an der bisher ständig benützten Wohnung nicht aufgegeben; `mietwohnungErrichtung`: Förderung zur Errichtung von Mietwohnungen
      (der Ersterwerb ist nicht ausgenommen). -/
  | vorwohnung (mietwohnungErrichtung : Bool)
  /-- lit g: nicht binnen sechs Monaten nach der Vollendungsmeldung bezogen; `erstreckt`: aus wichtigen Gründen bis zu diesem Tag. -/
  | bezug (meldungEingelangt : Datum) (bezogenAm erstreckt : Option Datum)
  /-- Abs 2: Förderung erschlichen oder durch unrichtige Angaben erwirkt. -/
  | unrichtigeAngaben
  /-- Sonstige Verpflichtung aus dem Kreditvertrag (lit a Teil 2). -/
  | sonstigeVerpflichtung (schriftlichGemahnt angemesseneFrist : Bool) (wichtigeGruende : Wertung)

/-- § 6 Abs 1 lit g: Ende der sechsmonatigen Bezugsfrist, zwischen dem rechnerischen Tag und dem nach der Zivilrechtsregel verschobenen. -/
def bezugsEnde (k : Fristkalender) (meldung : Datum) : Ende :=
  let tag := Datum.toTag (Datum.plusMonate meldung 6)
  Ende.aus tag (Regel.zivilrecht.ende k tag).spaet

/-- Ist zum Tag `heute` die Bezugsfrist versäumt, ohne dass bis dahin bezogen wurde? Eine Erstreckung verlängert, sie verkürzt nie.
    Bei einer Meldung vor 2000 `offen` (die Tageszählung beginnt 2000). -/
def bezugVersaeumt (k : Fristkalender) (heute meldung : Datum) (bezogen erstreckt : Option Datum) : Wertung :=
  if Datum.lt meldung ⟨2000, 1, 1⟩ then .offen else
  let ende := bezugsEnde k meldung
  let gesetzlich := Wertung.und (Wertung.nicht (ende.rechtzeitig (Datum.toTag heute)))
    (match bezogen with
      | none => .ja
      | some b => Wertung.nicht (ende.rechtzeitig (Datum.toTag b)))
  match erstreckt with
  | none => gesetzlich
  | some bis =>
      Wertung.und gesetzlich (Wertung.ofBool (Datum.lt bis heute && (bezogen.map (fun b => Datum.lt bis b)).getD true))

/-- § 6 (und nach § 12 sinngemäß für die Erneuerung): Welche Klausel verlangt das Gesetz für die Lage? -/
def kreditregel (k : Fristkalender) (heute : Datum) : Kreditlage → Klausel
  | .zahlung m f gr => wenn (Wertung.und (Wertung.ofBool (m && f)) (Wertung.nicht gr)) .kuendigungMitFrist
  | .sonstigeVerpflichtung m f gr => wenn (Wertung.und (Wertung.ofBool (m && f)) (Wertung.nicht gr)) .kuendigungMitFrist
  | .zweckwidrig => .kuendigungMitFrist
  | .erhaltung => .kuendigungMitFrist
  | .umbau zustimmung => wenn (Wertung.ofBool (!zustimmung)) .kuendigungMitFrist
  | .leerstand abwesend ausnahme => wenn (Wertung.und (Wertung.nicht abwesend) (Wertung.ofBool (!ausnahme))) .kuendigungMitFrist
  | .vorwohnung miete => wenn (Wertung.ofBool (!miete)) .kuendigungMitFrist
  | .bezug meldung bezogen erstreckt => wenn (bezugVersaeumt k heute meldung bezogen erstreckt) .kuendigungMitFrist
  | .unrichtigeAngaben => .fristlos

/-- § 6 für Errichtungskredite, § 12 für Erneuerungskredite. `none` für Verträge vor dem 11. April 2015.
    @key 20000363/p6/abs1
    @key 20000363/p6/abs2
    @key 20000363/p12 -/
def kreditklausel (k : Fristkalender) (abschlussAm heute : Datum) (lage : Kreditlage) : Option Klausel :=
  if Datum.lt abschlussAm fassung then none else some (kreditregel k heute lage)

/-- § 6 Abs 1: Ist die im Vertrag vereinbarte Kündigungsfrist (Monate) zulässig?
    @key 20000363/p6/abs1/satz1 -/
def kuendigungsfristZulaessig (monate : Nat) : Bool := decide (monate ≤ 6)

/-- Die Zuschussarten der §§ 7, 7a, 13 und 13a. -/
inductive Zuschussart where
  /-- Zuschuss zum Schuldendienst bei Errichtung (§ 7). -/
  | schuldendienstErrichtung
  /-- Einmalzuschuss bei Errichtung (§ 7a). -/
  | einmalErrichtung
  /-- Zuschuss zum Schuldendienst bei Erneuerung (§ 13). -/
  | schuldendienstErneuerung
  /-- Einmalzuschuss bei Erneuerung (§ 13a). -/
  | einmalErneuerung
  deriving DecidableEq, Repr

/-- Die Lagen, die für Zuschüsse genannt sind. -/
inductive Zuschusslage where
  /-- Geförderter Kredit nicht bestimmungsgemäß verwendet (§ 7 Abs 1 lit a). -/
  | kreditZweckwidrig
  /-- Eigentum oder Baurecht ohne Zustimmung durch Rechtsgeschäft unter Lebenden übertragen (§ 7 Abs 1 lit b). -/
  | uebertragungOhneZustimmung
  /-- In der Zusage festgelegte Verpflichtungen nicht erfüllt. -/
  | verpflichtungen
  /-- Förderung aufgrund unrichtiger Angaben erwirkt oder erschlichen. -/
  | unrichtigeAngaben
  /-- Geförderter Kredit gekündigt (§ 13). -/
  | kreditGekuendigt
  /-- Erhaltung unterlassen (§ 13 lit a). -/
  | erhaltung
  /-- Ohne Zustimmung umgewandelt oder widmungswidrig verwendet (§ 13 lit b). -/
  | umwandlung
  deriving DecidableEq, Repr

/-- §§ 7, 7a, 13, 13a: Welche Klausel muss die Zusage für die Lage enthalten? `none` für Zusagen vor dem 11. April 2015.
    @key 20000363/p7/abs1
    @key 20000363/p7a
    @key 20000363/p13
    @key 20000363/p13a -/
def zuschussklausel (abschlussAm : Datum) : Zuschussart → Zuschusslage → Option Klausel
  | art, lage =>
    if Datum.lt abschlussAm fassung then none
    else some <| match art, lage with
      | .schuldendienstErrichtung, .kreditZweckwidrig => .einstellungUndRueckforderung
      | .schuldendienstErrichtung, .uebertragungOhneZustimmung => .einstellungUndRueckforderung
      | .schuldendienstErrichtung, .verpflichtungen => .einstellungUndRueckforderung
      | .schuldendienstErrichtung, .unrichtigeAngaben => .einstellungUndRueckforderung
      | .einmalErrichtung, .verpflichtungen => .rueckforderung
      | .einmalErrichtung, .unrichtigeAngaben => .rueckforderung
      | .einmalErneuerung, .verpflichtungen => .rueckforderung
      | .einmalErneuerung, .unrichtigeAngaben => .rueckforderung
      | .schuldendienstErneuerung, .kreditGekuendigt => .einstellungUndRueckforderung
      | .schuldendienstErneuerung, .erhaltung => .einstellungUndRueckforderung
      | .schuldendienstErneuerung, .umwandlung => .einstellungUndRueckforderung
      | .schuldendienstErneuerung, .verpflichtungen => .einstellungUndRueckforderung
      | .schuldendienstErneuerung, .unrichtigeAngaben => .einstellungUndRueckforderung
      | _, _ => .keine

/-- § 7 Abs 2: Müssen die Zuschüsse jedenfalls eingestellt werden? Der Satz steht nur beim Zuschuss zum Schuldendienst bei Errichtung; sonst `none`.
    @key 20000363/p7/abs2 -/
def zuschussJedenfallsEinzustellen : Zuschussart → Bool → Option Bool
  | .schuldendienstErrichtung, true => some true
  | _, _ => none

/-- Die Lagen der Wohnbeihilfe (§ 17 lit a bis g). -/
inductive Beihilfelage where
  /-- lit a: Mietvertrag aufgelöst. -/
  | mietvertragAufgeloest
  /-- lit b: keine oder zu geringe Miet- oder Kreditzahlungen. -/
  | zahlungsluecke
  /-- lit c: nicht bestimmungsgemäß benützt. -/
  | zweckwidrig
  /-- lit d: weitere Wohnung in Nutzung oder Eigentum des Förderungswerbers oder eines Haushaltsmitglieds. -/
  | weitereWohnung
  /-- lit e: vertragliches Wohnrecht. -/
  | wohnrecht
  /-- lit f: sonstige Verpflichtungen aus der Zusage verletzt. -/
  | verpflichtungen
  /-- lit g: unrichtige Angaben. -/
  | unrichtigeAngaben
  /-- Nichts davon. -/
  | unveraendert
  deriving DecidableEq, Repr

/-- § 17: Muss die Zusage die Einstellung und Rückforderung für die Lage festlegen? `none` für Zusagen vor dem 11. April 2015.
    @key 20000363/p17 -/
def wohnbeihilfeklausel (abschlussAm : Datum) (lage : Beihilfelage) : Option Klausel :=
  if Datum.lt abschlussAm fassung then none
  else some (if lage = .unveraendert then .keine else .einstellungUndRueckforderung)

/-! ## Beispiele und Sätze -/

def vertrag2020 : Datum := ⟨2020, 6, 2⟩
def heute2026 : Datum := ⟨2026, 11, 2⟩

theorem kuendigungsfrist_laengstens_sechs :
    kuendigungsfristZulaessig 6 = true ∧ kuendigungsfristZulaessig 7 = false ∧ kuendigungsfristZulaessig 0 = true := by decide

theorem zahlungsverzug_wichtige_gruende :
    kreditklausel kalender2026 vertrag2020 heute2026 (.zahlung true true .nein) = some .kuendigungMitFrist ∧
    kreditklausel kalender2026 vertrag2020 heute2026 (.zahlung true true .ja) = some .keine ∧
    kreditklausel kalender2026 vertrag2020 heute2026 (.zahlung true true .offen) = some .offen ∧
    kreditklausel kalender2026 vertrag2020 heute2026 (.zahlung false true .nein) = some .keine := by decide

/-- § 6 Abs 1 letzter Satz. -/
theorem lit_f_nicht_bei_mietwohnungen :
    kreditklausel kalender2026 vertrag2020 heute2026 (.vorwohnung true) = some .keine ∧
    kreditklausel kalender2026 vertrag2020 heute2026 (.vorwohnung false) = some .kuendigungMitFrist := by decide

/-- Vollendungsmeldung am 2. März 2026: Bezug bis 2. September; am 3. September ist die Frist versäumt. -/
theorem bezugsfrist :
    kreditklausel kalender2026 vertrag2020 ⟨2026, 9, 2⟩ (.bezug ⟨2026, 3, 2⟩ none none) = some .keine ∧
    kreditklausel kalender2026 vertrag2020 ⟨2026, 9, 3⟩ (.bezug ⟨2026, 3, 2⟩ none none) = some .kuendigungMitFrist ∧
    kreditklausel kalender2026 vertrag2020 ⟨2026, 9, 3⟩ (.bezug ⟨2026, 3, 2⟩ (some ⟨2026, 9, 2⟩) none) = some .keine ∧
    kreditklausel kalender2026 vertrag2020 ⟨2026, 9, 3⟩ (.bezug ⟨2026, 3, 2⟩ (some ⟨2026, 9, 3⟩) none) = some .kuendigungMitFrist ∧
    kreditklausel kalender2026 vertrag2020 ⟨2026, 9, 3⟩ (.bezug ⟨2026, 3, 2⟩ none (some ⟨2026, 12, 31⟩)) = some .keine ∧
    kreditklausel kalender2026 vertrag2020 ⟨2027, 1, 4⟩ (.bezug ⟨2026, 3, 2⟩ none (some ⟨2026, 12, 31⟩)) = some .kuendigungMitFrist := by decide

/-- Eine Erstreckung vor das gesetzliche Ende verkürzt nicht. -/
theorem erstreckung_verkuerzt_nicht :
    kreditklausel kalender2026 vertrag2020 ⟨2026, 6, 1⟩ (.bezug ⟨2026, 3, 2⟩ none (some ⟨2026, 5, 1⟩)) = some .keine := by decide

/-- Vollendungsmeldung am 5. März 2026: Der rechnerische Tag 5. September ist ein Samstag; bis Montag, 7. September, ist das Ergebnis offen. -/
theorem bezugsfrist_wochenende :
    kreditklausel kalender2026 vertrag2020 ⟨2026, 9, 5⟩ (.bezug ⟨2026, 3, 5⟩ none none) = some .keine ∧
    kreditklausel kalender2026 vertrag2020 ⟨2026, 9, 7⟩ (.bezug ⟨2026, 3, 5⟩ none none) = some .offen ∧
    kreditklausel kalender2026 vertrag2020 ⟨2026, 9, 8⟩ (.bezug ⟨2026, 3, 5⟩ none none) = some .kuendigungMitFrist := by decide

/-- Eigennutzungswohnung steht leer: Die Richtlinienausnahme (§ 18 Abs 3 lit c) oder ein genannter Abwesenheitsgrund nimmt den Grund weg. -/
theorem vbg_leerstand_ausnahmen :
    kreditklausel kalender2026 vertrag2020 heute2026 (.leerstand .nein false) = some .kuendigungMitFrist ∧
    kreditklausel kalender2026 vertrag2020 heute2026 (.leerstand .ja false) = some .keine ∧
    kreditklausel kalender2026 vertrag2020 heute2026 (.leerstand .nein true) = some .keine ∧
    kreditklausel kalender2026 vertrag2020 heute2026 (.leerstand .offen false) = some .offen := by decide

theorem vbg_fassungsgrenze :
    kreditklausel kalender2026 ⟨2015, 4, 10⟩ heute2026 .zweckwidrig = none ∧
    kreditklausel kalender2026 ⟨2015, 4, 11⟩ heute2026 .zweckwidrig = some .kuendigungMitFrist ∧
    wohnbeihilfeklausel ⟨2015, 4, 10⟩ .wohnrecht = none ∧ zuschussklausel ⟨2015, 4, 10⟩ .einmalErrichtung .verpflichtungen = none := by
  decide

theorem unrichtige_angaben_fristlos :
    kreditklausel kalender2026 vertrag2020 heute2026 .unrichtigeAngaben = some .fristlos := by decide

/-- Einmalzuschüsse kennen genau zwei Gründe. -/
theorem einmalzuschuss_zwei_gruende (lage : Zuschusslage) :
    (zuschussklausel vertrag2020 .einmalErrichtung lage = some .rueckforderung ↔ lage = .verpflichtungen ∨ lage = .unrichtigeAngaben) ∧
    (zuschussklausel vertrag2020 .einmalErneuerung lage = some .rueckforderung ↔ lage = .verpflichtungen ∨ lage = .unrichtigeAngaben) := by
  cases lage <;> decide

theorem zuschussgruende :
    zuschussklausel vertrag2020 .schuldendienstErrichtung .uebertragungOhneZustimmung = some .einstellungUndRueckforderung ∧
    zuschussklausel vertrag2020 .schuldendienstErneuerung .uebertragungOhneZustimmung = some .keine ∧
    zuschussklausel vertrag2020 .schuldendienstErneuerung .erhaltung = some .einstellungUndRueckforderung ∧
    zuschussklausel vertrag2020 .schuldendienstErrichtung .erhaltung = some .keine ∧
    zuschussJedenfallsEinzustellen .schuldendienstErrichtung true = some true ∧
    zuschussJedenfallsEinzustellen .schuldendienstErneuerung true = none ∧
    zuschussJedenfallsEinzustellen .schuldendienstErrichtung false = none := by decide

/-- Jede in § 17 genannte Lage verlangt die Klausel. -/
theorem wohnbeihilfe_alle_gruende (lage : Beihilfelage) :
    wohnbeihilfeklausel vertrag2020 lage = some .einstellungUndRueckforderung ↔ lage ≠ .unveraendert := by
  cases lage <;> decide

end AustrianLawLean.VbgWBFG.Rueckforderung
