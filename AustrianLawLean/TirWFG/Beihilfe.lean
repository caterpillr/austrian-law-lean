import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Beihilfen (§§ 11, 17 Abs 4 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 24. Dezember 2026:
§ 11 (`LTI40033760`, seit 1. Juli 2012), § 17 (`LTI40051022`, seit 1. September 2024), § 45 (`LTI40040209`). Frühere Fassung des § 11
(`LTI40006184`, mit „Förderungsdarlehen“ statt „Förderungskredit“). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 11 Abs 1:** „Natürlichen Personen kann zur Erleichterung der Belastung durch den Wohnungsaufwand auf Grund der anrechenbaren
  Annuitätenleistung oder des Mietzinses für eine durch Förderungskredite oder Annuitätenzuschüsse geförderte Wohnung eine Beihilfe gewährt werden.“
* **§ 11 Abs 2 (Auszug):** „Die Beihilfe wird dem Eigentümer einer Eigentumswohnung oder eines Eigenheimes in verdichteter Bauweise oder dem
  Mieter gewährt, wenn der Wohnungsaufwand unter Zugrundelegung eines nach der Anzahl der im gemeinsamen Haushalt lebenden Personen
  angemessenen Ausmaßes der Nutzfläche das in bezug auf das monatliche Familieneinkommen zumutbare Ausmaß übersteigt.“ Und: „Das zumutbare
  Ausmaß des Wohnungsaufwandes darf 25 v.H. des monatlichen Familieneinkommens nicht übersteigen.“ Und: „Bei sonstigen Eigenheimen wird eine
  Beihilfe nur in besonderen Härtefällen gewährt.“
* **§ 11 Abs 3:** „Beihilfen unter 7,- Euro werden nicht gewährt. In besonderen Härtefällen kann die Beihilfe für höchstens drei Monate auch
  rückwirkend gewährt werden.“
* **§ 11 Abs 4:** „innerhalb eines Monats von dem Zeitpunkt an, in dem er von diesem Umstand Kenntnis erlangt hat, mitzuteilen.“
* **§ 11 Abs 6:** „Zu Unrecht empfangene Beihilfen sind zurückzuzahlen.“
* **§ 17 Abs 6 (Auszug):** Vom Erfordernis der Volljährigkeit und der Entscheidungsfähigkeit „kann aus dringenden sozialen Gründen abgesehen werden“.
* **§ 17 Abs 4:** „Beihilfen dürfen nur gewährt werden: a) volljährigen und entscheidungsfähigen österreichischen Staatsbürgern und b) anderen
  volljährigen und entscheidungsfähigen natürlichen Personen, die seit mindestens fünf Jahren in Tirol ihren Hauptwohnsitz haben.“

## Geltungsbeginn

`anspruchsvoraussetzungen` antwortet erst ab dem 1. September 2024 (Fassung des § 17). `einstellungsGrund` und `meldeEnde` gelten ab dem
1. Juli 2012 (Fassung des § 11; das Modell beantwortet frühere Tage mit `none`). Nach § 45 Abs 1 gelten die §§ 11 und 27 Abs 1 lit d anstelle der
Bestimmungen über die Wohnbeihilfe auch für frühere Zusicherungen. `auszahlbar`, `rueckwirkendZulaessig` und `rueckzahlungCent` nehmen keinen
Tag und geben nur die geltende Fassung wieder; § 45 Abs 5 lässt Beihilfen auch für bestimmte Bundesförderungen gewähren.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `ris.py judikatur` ‚Wohnbauförderung Tirol Wohnbeihilfe‘ beim `Vfgh` (Rechtssätze: kein Treffer) und
‚Tiroler Wohnbauförderungsgesetz Wohnbeihilfe‘ beim `Vwgh` (Entscheidungstexte: ein Treffer, VwGH 96/05/0269 zum niederösterreichischen Recht).
Keine Entscheidung zu § 11 TWFG 1991 gefunden.

## Lesarten

* **Die Beihilfe ist ein Ermessen** („kann“ in Abs 1); die Voraussetzungen erfüllen heißt nicht, dass sie zusteht. Die Höhe steht nicht im Gesetz
  (Richtlinien nach § 35).
* **„zumutbare Ausmaß“**: Die Richtlinien legen es fest, höchstens 25 v. H. Übersteigt der Aufwand (nach anderen Zuschüssen) 25 v. H. des
  Familieneinkommens, ist die Voraussetzung für jede zulässige Festlegung erfüllt; darunter hängt sie von der Festlegung ab (`offen`, wenn
  sie nicht bekannt ist). Der Vergleich ist „übersteigt“ (genau 25 v. H. reicht nicht).
* **Die Monatsfrist des Abs 4:** Ob sich ein Ende am Samstag, Sonntag oder Feiertag nach der Zivilrechtsregel (`Regel.zivilrecht`) verschiebt,
  sagt der Text nicht; dazwischen ist das Ergebnis `offen`.
* **§ 17 Abs 6** ist ein Ermessen: Liegen dringende soziale Gründe vor, ist offen, ob vom Erfordernis abgesehen wird.

## Befunde

* **Übersteigt der Aufwand für die angemessene Nutzfläche, nach Abzug anderer Zuschüsse, ein Viertel des Familieneinkommens, ist die
  Belastungsschwelle immer erfüllt** (`ueber_viertel_immer_belastet`).
* **Beihilfen unter 7 Euro gibt es nicht** (`bagatelle`).

## Nicht modelliert

* Die Höhe der Beihilfe, die anrechenbare Nutzfläche und das Familieneinkommen (Richtlinien, § 2), § 11 Abs 3 letzter Satz (Auszahlung an den
  Kreditempfänger), Abs 7 (gemeinsame Berechnung).
* Langfristig Aufenthaltsberechtigte: Art 11 Abs 1 lit d und f der Richtlinie 2003/109/EG (Gleichbehandlung beim Sozialschutz und
  beim Zugang zu Wohnraum, mit den Grenzen des Abs 4) und EuGH 10. 6. 2021, C-94/20, *Land Oberösterreich* (Sprachnachweis bei der
  Wohnbeihilfe). Ob und wie § 17a Abs 3 TWFG sie erfasst, ist nicht geprüft; `persoenlich` gibt für sie ohne fünf Jahre
  Hauptwohnsitz `offen`.
* § 45 Abs 5 (Beihilfen für Wohnungen mit Bundesförderung) außer als Teil der Eingabe `gefoerdert`.
* @nicht-modelliert 20000205/p11/abs3/satz3: Auszahlung an den Kreditempfänger nach § 9 Abs 1; ein Zahlungsweg ohne Frist oder Betrag.
* @nicht-modelliert 20000205/p11/abs7: Befugnis zur gemeinsamen Berechnung bei Errichtung und Sanierung; die Höhe der Beihilfe ist nicht modelliert.
* @nicht-modelliert 20000205/p17/abs1: Förderungswerber um einen Förderungskredit oder Sanierungszuschuss (Grundeigentum, Baurecht); Gewährung, nicht Beihilfe.
* @nicht-modelliert 20000205/p17/abs2: Kreis der Werber um Förderungskredite; Gewährung des Kredits, nicht Beihilfe.
* @nicht-modelliert 20000205/p17/abs3: Staatsbürgerschaft bei Zuschüssen; Gewährung der Zuschüsse, nicht Beihilfe.
* @nicht-modelliert 20000205/p17/abs5: Bürgschaften.
* @nicht-modelliert 20000205/p17/abs7: Ausschluss gemeinnütziger Bauvereinigungen mit offenen Mängeln von der Förderung; betrifft keine Beihilfe an natürliche Personen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 17 Abs 4 TWFG 1991 | `anspruchsvoraussetzungen`, `ueber_viertel_immer_belastet`, `einstellungsGrund`

namespace AustrianLawLean.TirWFG.Beihilfe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-- Beginn der geltenden Fassung des § 17 (`LTI40051022`). -/
def fassung17 : Datum := ⟨2024, 9, 1⟩

/-- Beginn der geltenden Fassung des § 11 (`LTI40033760`). -/
def fassung11 : Datum := ⟨2012, 7, 1⟩

/-- Wohnverhältnis für § 11 Abs 2. -/
inductive Wohnung where
  /-- Eigentümer einer Eigentumswohnung. -/
  | eigentumswohnung
  /-- Eigentümer eines Eigenheimes in verdichteter Bauweise. -/
  | eigenheimVerdichtet
  /-- Mieter. -/
  | mieter
  /-- Eigentümer eines sonstigen Eigenheimes (nur in besonderen Härtefällen). -/
  | sonstigesEigenheim
  deriving DecidableEq, Repr

/-- Die Tatsachen für die Voraussetzungen. -/
structure Antrag where
  natuerlichePerson : Bool
  /-- Die Wohnung ist durch Förderungskredit oder Annuitätenzuschuss gefördert (Abs 1) oder fällt unter § 45 Abs 5. -/
  gefoerdert : Bool
  wohnung : Wohnung
  haertefall : Wertung
  /-- Österreichische Staatsbürgerschaft (§ 17 Abs 4 lit a; Gleichstellung nach § 17a ist hier mitgemeint). -/
  staatsbuerger : Bool
  /-- Seit wann der Hauptwohnsitz in Tirol liegt (lit b); `none`: keiner. -/
  hauptwohnsitzSeit : Option Datum
  volljaehrigEntscheidungsfaehig : Bool
  /-- Langfristig aufenthaltsberechtigt im Sinn der Richtlinie 2003/109/EG (nicht schon als `staatsbuerger` geführt). Ob eine solche
  Person die Beihilfe ohne fünf Jahre Hauptwohnsitz beanspruchen kann, ist offen. -/
  langfristigAufenthaltsberechtigt : Bool
  /-- § 17 Abs 6: dringende soziale Gründe, von Volljährigkeit und Entscheidungsfähigkeit abzusehen. -/
  dringendeSozialeGruende : Wertung
  /-- Monatlicher Wohnungsaufwand in Cent nach Abzug anderer Zuschüsse, für die angemessene Nutzfläche. -/
  aufwandCent : Nat
  /-- Monatliches Familieneinkommen in Cent. -/
  einkommenCent : Nat
  /-- Zumutbarer Anteil nach den Richtlinien in Tausendsteln, falls bekannt. -/
  zumutbarPromille : Option Nat

/-- § 11 Abs 2: Übersteigt der Aufwand das zumutbare Ausmaß? Ohne bekannte Festlegung entscheidet nur der Höchstsatz von 25 v. H.
    @key 20000205/p11/abs2 -/
def belastet (a : Antrag) : Wertung :=
  match a.zumutbarPromille with
  | some p => Wertung.ofBool (decide (a.einkommenCent * min p 250 < a.aufwandCent * 1000))
  | none => if a.einkommenCent * 250 < a.aufwandCent * 1000 then .ja else if a.aufwandCent = 0 then .nein else .offen

/-- § 17 Abs 4 und 6: Staatsbürger oder seit mindestens fünf Jahren Hauptwohnsitz in Tirol, und volljährig und entscheidungsfähig; davon kann aus
    dringenden sozialen Gründen abgesehen werden (dann `offen`, Ermessen). Ohne beides ergibt langfristige Aufenthaltsberechtigung
    `offen` (Unionsrecht, Dateikopf).
    @key 20000205/p17/abs4
    @key 20000205/p17/abs6 -/
def persoenlich (heute : Datum) (a : Antrag) : Wertung :=
  Wertung.und
    (Wertung.oder (Wertung.ofBool (a.staatsbuerger || (a.hauptwohnsitzSeit.map (fun s => Datum.le (Datum.plusJahre s 5) heute)).getD false))
      (if a.langfristigAufenthaltsberechtigt then .offen else .nein))
    (if a.volljaehrigEntscheidungsfaehig then .ja
     else match a.dringendeSozialeGruende with
       | .nein => .nein
       | _ => .offen)

/-- § 11 Abs 2: Kommt die Wohnung in Betracht? -/
def wohnungOk (a : Antrag) : Wertung :=
  match a.wohnung with
  | .sonstigesEigenheim => a.haertefall
  | _ => .ja

/-- § 11 Abs 1, 2 und § 17 Abs 4: Sind die Voraussetzungen erfüllt? `ja` heißt nur, dass eine Beihilfe gewährt werden *kann*. `none` vor dem
    1. September 2024.
    @key 20000205/p11/abs1 -/
def anspruchsvoraussetzungen (heute : Datum) (a : Antrag) : Option Wertung :=
  if Datum.lt heute fassung17 then none
  else some (Wertung.und (Wertung.und (Wertung.ofBool (a.natuerlichePerson && a.gefoerdert)) (persoenlich heute a))
    (Wertung.und (wohnungOk a) (belastet a)))

/-- § 11 Abs 3 Satz 1: Beihilfen unter 7 Euro werden nicht gewährt.
    @key 20000205/p11/abs3/satz1 -/
def auszahlbar (betragCent : Nat) : Bool := decide (700 ≤ betragCent)

/-- § 11 Abs 3 Satz 2: Für wie viele Monate kann rückwirkend gewährt werden? Höchstens drei, nur in besonderen Härtefällen.
    @key 20000205/p11/abs3/satz2 -/
def rueckwirkendZulaessig (haertefall : Wertung) (monate : Nat) : Wertung :=
  if monate = 0 then .ja
  else Wertung.und haertefall (Wertung.ofBool (decide (monate ≤ 3)))

/-- § 11 Abs 4: Ende der Monatsfrist zur Meldung eines Umstandes ab Kenntnis. `none` vor dem 1. Juli 2012.
    @key 20000205/p11/abs4 -/
def meldeEnde (k : Fristkalender) (kenntnisAm : Datum) : Option Ende :=
  if Datum.lt kenntnisAm fassung11 then none
  else
    let tag := Datum.toTag (Datum.plusMonate kenntnisAm 1)
    some (Ende.aus tag (Regel.zivilrecht.ende k tag).spaet)

/-- Gründe des § 11 Abs 5 für die Einstellung. -/
inductive Einstellungsgrund where
  /-- lit a: Voraussetzungen weggefallen. -/
  | voraussetzungenWeg
  /-- lit b: Vertrag aufgelöst **und** Objekt geräumt. -/
  | vertragUndRaeumung (aufgeloest geraeumt : Bool)
  /-- lit c: Förderungskredit zur Gänze zurückgezahlt. -/
  | kreditZurueckgezahlt
  /-- lit d: keine Zuschüsse mehr (bei festgelegter Rückzahlung auch diese abgeschlossen). -/
  | keineZuschuesse (rueckzahlungFestgelegt rueckzahlungAbgeschlossen : Bool)
  /-- lit e: Benützung entgegen dem Gesetz. -/
  | falscheBenuetzung
  /-- lit f: Rückzahlungsverpflichtungen für die Finanzierungskredite nicht erfüllt. -/
  | rueckstand

/-- § 11 Abs 5: Ist die Beihilfe einzustellen? `none` vor dem 1. Juli 2012.
    @key 20000205/p11/abs5 -/
def einstellungsGrund (heute : Datum) (g : Einstellungsgrund) : Option Bool :=
  if Datum.lt heute fassung11 then none
  else some <| match g with
    | .voraussetzungenWeg => true
    | .vertragUndRaeumung a r => a && r
    | .kreditZurueckgezahlt => true
    | .keineZuschuesse festgelegt abgeschlossen => !festgelegt || abgeschlossen
    | .falscheBenuetzung => true
    | .rueckstand => true

/-- § 11 Abs 6: Zu Unrecht Empfangenes ist zurückzuzahlen.
    @key 20000205/p11/abs6 -/
def rueckzahlungCent (empfangenCent zustehendCent : Nat) : Nat := empfangenCent - zustehendCent

/-! ## Beispiele und Sätze -/

/-- Mieter, Staatsbürger, 500 Euro Aufwand bei 1 500 Euro Einkommen. -/
def musterAntrag : Antrag :=
  { natuerlichePerson := true, gefoerdert := true, wohnung := .mieter, haertefall := .nein, staatsbuerger := true, hauptwohnsitzSeit := none,
    volljaehrigEntscheidungsfaehig := true, langfristigAufenthaltsberechtigt := false, dringendeSozialeGruende := .nein, aufwandCent := 50000,
    einkommenCent := 150000, zumutbarPromille := none }

def heute2026 : Datum := ⟨2026, 11, 2⟩

theorem muster_belastet : anspruchsvoraussetzungen heute2026 musterAntrag = some .ja := by decide

/-- Genau 25 v. H. reicht nicht ohne Kenntnis der Richtlinie (dann offen), ein Cent mehr genügt immer. -/
theorem grenze_viertel :
    belastet { musterAntrag with aufwandCent := 37500 } = .offen ∧ belastet { musterAntrag with aufwandCent := 37501 } = .ja ∧
    belastet { musterAntrag with aufwandCent := 37500, zumutbarPromille := some 250 } = .nein ∧
    belastet { musterAntrag with aufwandCent := 37500, zumutbarPromille := some 200 } = .ja ∧
    belastet { musterAntrag with aufwandCent := 37500, zumutbarPromille := some 900 } = .nein := by decide

/-- Für jede Festlegung der Richtlinien gilt: Wer mehr als ein Viertel aufwendet, ist belastet. -/
theorem ueber_viertel_immer_belastet (a : Antrag) (h : a.einkommenCent * 250 < a.aufwandCent * 1000) : belastet a = .ja := by
  unfold belastet
  split
  · next p _ =>
    have : a.einkommenCent * min p 250 ≤ a.einkommenCent * 250 := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
    simp [Wertung.ofBool, Nat.lt_of_le_of_lt this h]
  · simp [h]

example : belastet { musterAntrag with zumutbarPromille := some 100 } = .ja :=
  ueber_viertel_immer_belastet _ (by decide)

theorem persoenliche_voraussetzungen :
    persoenlich heute2026 { musterAntrag with staatsbuerger := false, hauptwohnsitzSeit := some ⟨2021, 11, 2⟩ } = .ja ∧
    persoenlich heute2026 { musterAntrag with staatsbuerger := false, hauptwohnsitzSeit := some ⟨2021, 11, 3⟩ } = .nein ∧
    persoenlich heute2026 { musterAntrag with staatsbuerger := false } = .nein ∧
    persoenlich heute2026 { musterAntrag with volljaehrigEntscheidungsfaehig := false } = .nein ∧
    persoenlich heute2026 { musterAntrag with volljaehrigEntscheidungsfaehig := false, dringendeSozialeGruende := .ja } = .offen ∧
    persoenlich heute2026 { musterAntrag with staatsbuerger := false, langfristigAufenthaltsberechtigt := true } = .offen ∧
    persoenlich heute2026 { musterAntrag with langfristigAufenthaltsberechtigt := true } = .ja := by decide

theorem sonstiges_eigenheim_haertefall :
    anspruchsvoraussetzungen heute2026 { musterAntrag with wohnung := .sonstigesEigenheim } = some .nein ∧
    anspruchsvoraussetzungen heute2026 { musterAntrag with wohnung := .sonstigesEigenheim, haertefall := .offen } = some .offen ∧
    anspruchsvoraussetzungen heute2026 { musterAntrag with gefoerdert := false } = some .nein ∧
    anspruchsvoraussetzungen ⟨2024, 8, 31⟩ musterAntrag = none := by decide

theorem bagatelle : auszahlbar 699 = false ∧ auszahlbar 700 = true := by decide

theorem rueckwirkung :
    rueckwirkendZulaessig .ja 3 = .ja ∧ rueckwirkendZulaessig .ja 4 = .nein ∧ rueckwirkendZulaessig .nein 1 = .nein ∧
    rueckwirkendZulaessig .offen 2 = .offen ∧ rueckwirkendZulaessig .nein 0 = .ja := by decide

/-- Kenntnis am 2. März 2026: Meldung bis 2. April (Gründonnerstag); am 3. April nicht mehr. -/
theorem meldefrist :
    (meldeEnde kalender2026 ⟨2026, 3, 2⟩).map (fun e => (e.rechtzeitig (Datum.toTag ⟨2026, 4, 2⟩), e.rechtzeitig (Datum.toTag ⟨2026, 4, 3⟩)))
      = some (.ja, .nein) ∧ meldeEnde kalender2026 ⟨2012, 6, 30⟩ = none := by decide

theorem einstellung_vertrag_nur_mit_raeumung :
    einstellungsGrund heute2026 (.vertragUndRaeumung true false) = some false ∧
    einstellungsGrund heute2026 (.vertragUndRaeumung true true) = some true ∧
    einstellungsGrund heute2026 (.keineZuschuesse true false) = some false ∧
    einstellungsGrund heute2026 (.keineZuschuesse false false) = some true ∧
    einstellungsGrund ⟨2012, 6, 30⟩ .rueckstand = none := by decide

theorem tir_rueckzahlung_beispiele : rueckzahlungCent 12000 9000 = 3000 ∧ rueckzahlungCent 9000 12000 = 0 := by decide

end AustrianLawLean.TirWFG.Beihilfe
