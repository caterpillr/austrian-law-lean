import AustrianLawLean.VStG.Strafverfahren

/-!
# Wiener Parkometergesetz 2006: Strafen, Auskunft, Kontrolle und Wertanpassung

Fassung: RIS, Landesrecht Wien, geltende Fassung vom 5. Dezember 2026, CC BY 4.0. Parkometergesetz
2006 (LGBl. Nr. 9/2006, zuletzt geändert durch LGBl. Nr. 17/2026; Gesetzesnummer 20000136): § 1
(`LWI40017545`), § 2 (`LWI40002577`), § 4 (`LWI40018079`, ab 1. Juli 2026), § 5 (`LWI40018080`), § 5a
(`LWI40017549`); W-ANOP (Gesetzesnummer 20000731) § 1 (`LWI40017767`).

Zitate:
* **§ 1 Abs 1a Parkometergesetz 2006:** „Wird der Magistrat gemäß § 88 Abs. 3a der Wiener
  Stadtverfassung, LGBl. für Wien Nr. 28/1968, zuletzt geändert durch LGBl. für Wien Nr. 22/2003,
  zur Vornahme einer Wertanpassung der Abgabe nach Abs. 1 ermächtigt, so hat dieser die Anpassung
  nur vorzunehmen, wenn sich eine Erhöhung bzw. Verminderung der jeweils geltenden Abgabenhöhe für
  jede halbe Stunde Abstellzeit in der Höhe von mindestens 5 Cent ergibt. Die Änderung hat im
  Ausmaß der Erhöhung oder Verminderung des Indexes zum Stichtag 30. Juni in Schritten von vollen
  5 Cent zu erfolgen. Dabei sind Teilbeträge von weniger als 3 Cent auf die vorigen 10 Cent
  abzurunden; ebenso Teilbeträge von weniger als 8 Cent auf die vorigen 5 Cent. Teilbeträge von
  mindestens 3 Cent sind auf die nächsten 5 Cent aufzurunden; ebenso Teilbeträge von mindestens 8
  Cent auf die nächsten 10 Cent.“
* **§ 2 Parkometergesetz 2006:** „(1) Der Zulassungsbesitzer und jeder, der einem Dritten das Lenken
  eines mehrspurigen Kraftfahrzeuges oder die Verwendung eines mehrspurigen Kraftfahrzeuges
  überlässt, für dessen Abstellen gemäß Verordnung des Wiener Gemeinderates eine
  Parkometerabgabe zu entrichten war, hat, falls das Kraftfahrzeug in einer gebührenpflichtigen
  Kurzparkzone gemäß § 25 StVO 1960, BGBl. Nr. 159/1960, in der Fassung des Bundesgesetzes BGBl. I
  Nr. 99/2005, abgestellt war, dem Magistrat darüber Auskunft zu geben, wem er das Kraftfahrzeug
  zu einem bestimmten Zeitpunkt überlassen gehabt hat. (2) Die Auskunft, welche den Namen und die
  Anschrift der betreffenden Person enthalten muss, ist unverzüglich, im Falle einer schriftlichen
  Aufforderung binnen zwei Wochen nach Zustellung, zu erteilen; […]“
* **§ 4 Abs 1 bis 4 Parkometergesetz 2006:** „(1) Handlungen oder Unterlassungen, durch die die
  Abgabe hinterzogen oder fahrlässig verkürzt wird, sind als Verwaltungsübertretungen mit
  Geldstrafen bis zu 730 Euro zu bestrafen. (2) Übertretungen des § 2 sind als
  Verwaltungsübertretungen mit Geldstrafen bis zu 730 Euro zu bestrafen. (3) Die sonstigen
  Übertretungen der Gebote und Verbote dieses Gesetzes und der auf Grund dieses Gesetzes
  erlassenen Verordnungen sind als Verwaltungsübertretungen mit Geldstrafen bis zu 240 Euro zu
  bestrafen. (4) Bei allen gemäß Abs. 1 und 3 mit Strafe bedrohten Übertretungen der Gebote und
  Verbote dieses Gesetzes können mit Organstrafverfügung Geldstrafen bis zu 90 Euro eingehoben
  werden.“
* **§ 4 Abs 5 Satz 1 Parkometergesetz 2006:** „Bei den nach diesem Gesetz mit Strafe bedrohten
  Verwaltungsübertretungen können, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass 1. die
  Strafverfolgung des Lenkers aus in seiner Person gelegenen Gründen offenbar unmöglich oder
  wesentlich erschwert sein werde und 2. es sich um mehrfache und in einem zeitlichen Zusammenhang
  stehende Übertretungen handelt, die besonders ermächtigten Organe des Magistrats der Stadt Wien
  technische Sperren an das Fahrzeug anlegen, um den Lenker am Wegfahren zu hindern.“
* **§ 4 Abs 6 Parkometergesetz 2006:** „§ 33a Verwaltungsstrafgesetz 1991 – VStG, BGBl. Nr. 52/1991
  in der Fassung BGBl. I Nr. 57/2018, findet auf sämtliche Übertretungen nach diesem Gesetz und
  sämtliche Übertretungen der auf Grund dieses Gesetzes sowie der auf Grund einer
  bundesgesetzlichen Ermächtigung gemäß § 7 Abs. 5 Finanz-Verfassungsgesetz 1948, BGBl. Nr. 45,
  für das Abstellen mehrspuriger Kraftfahrzeuge in Kurzparkzonen gemäß § 25 StVO 1960 erlassenen
  Verordnungen keine Anwendung.“
* **§ 5 Abs 1 Parkometergesetz 2006:** „Die Überwachung der Einhaltung der mit Verordnung des
  Wiener Gemeinderates angeordneten Kontrollmaßnahmen erfolgt durch besonders ermächtigte Organe
  des Magistrats der Stadt Wien.“
* **§ 5a Abs 7 Satz 1 Parkometergesetz 2006:** „Liegt zu einem automatisiert erhobenen Kennzeichen
  weder eine für den Standort des Kraftfahrzeuges gültige Pauschalierungsvereinbarung noch ein
  gültiger elektronischer Parkschein vor, kann vom Bedienpersonal des Kontrollfahrzeuges ein
  Kontrollauftrag an Kontrollorgane übermittelt werden.“
* **§ 1 W-ANOP:** „Die in der Anlage angeführten Tatbestände von Verwaltungsübertretungen können
  mittels Anonymverfügung geahndet werden, wobei jeweils die zu den einzelnen Tatbeständen
  festgesetzten Geldstrafen zu verhängen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Wien, CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ParkometerG Wr 2006 §2" --gericht Vwgh` (8 Treffer, alle gesichtet), zu
§ 4 mit dem Normnamen „Parkometergesetz 2006 §4“ kein Treffer (der VwGH führt es als „ParkometerG Wr
2006“). Aus den Rechtssätzen (Wortlaut):
* VwGH Ra 2014/17/0032 (31. August 2016, `ECLI:AT:VWGH:2016:RA2014170032.L02`): „[…] in der
  angeforderten Auskunft [ist] jene physische Person zu nennen […], der zum fraglichen Zeitpunkt
  das mehrspurige Kraftfahrzeug überlassen war. Einem Auskunftsbegehren ist dann nicht entsprochen,
  wenn der Behörde mitgeteilt wird, das Fahrzeug einer Gesellschaft überlassen zu haben […] oder
  wenn zwei oder mehrere bestimmt bezeichnete Personen angegeben werden“ (`auskunftGenuegt`).
* Ebenda `.L03`: Einem Erhebungsersuchen kann auch durch die Auskunft entsprochen werden, das Fahrzeug
  niemandem überlassen zu haben; bei einer Gesellschaft als Zulassungsbesitzerin genügt das nicht,
  weil nicht gesagt ist, welche natürliche Person abgestellt hat (`auskunftGenuegt`).
* VwGH 2013/17/0033 (20. Jänner 2016, `ECLI:AT:VWGH:2016:2013170033.X04`): Die Verletzung der
  Auskunftspflicht nach § 2 und die Verkürzung der Parkometerabgabe nach § 4 Abs 1 „nicht denselben
  Tatbestand umfassen“ (keine unzulässige Doppelbestrafung). Im Modell sind es zwei getrennte
  Delikte (`Delikt`).
* Ebenda `.X05`: Die Verletzung der Auskunftspflicht ist ein Ungehorsamsdelikt (nicht modelliert).

## Befunde

* **Organstrafverfügung nie für die Auskunftsverletzung (`organ_nicht_fuer_auskunft`):** § 4 Abs 4
  erlaubt sie nur bei Übertretungen nach Abs 1 und 3, nicht nach Abs 2, auch wenn der Betrag unter
  90 Euro läge.
* **Der Organmandatsbetrag liegt nie über den Höchststrafen (`organ_unter_hoechststrafe`):** Was
  mit Organstrafverfügung möglich ist, ist höchstens 90 Euro (der Satz beweist `≤ 90` und
  `≤ hoechststrafe`), also nie mehr als die niedrigste Höchststrafe des Gesetzes (240 Euro).
* **Technische Sperre nur bei beiden Voraussetzungen (`sperre_nur_mit_beiden`):** Wer bloß eine der
  zwei Voraussetzungen des Abs 5 erfüllt (Strafverfolgung erschwert, mehrfache Übertretungen im
  zeitlichen Zusammenhang), wird nicht gesperrt.
* **Die Auskunft wird knapp, wenn sie schriftlich verlangt wird (`auskunft_schriftlich`):** Bei
  schriftlicher Aufforderung zwei Wochen nach Zustellung (14 Tage im Modell), sonst „unverzüglich“.
* **Rundung der Wertanpassung (`rundeAuf5_wie_gesetz`):** Die vier Rundungsregeln des § 1 Abs 1a sind
  gleichwertig mit: auf das nächste Vielfache von 5 Cent, wobei bei Rest 3 und 4 (modulo 5)
  aufgerundet und bei Rest 0, 1 und 2 abgerundet wird (Äquivalenzsatz). Die Anpassung unterbleibt unter 5 Cent
  (`anpassung_unter_5_cent`).
* **Beratung statt Strafe entfällt:** Nach Abs 6 ist § 33a VStG (Beratung) nicht anzuwenden; im
  Modell gibt es daher keine Beratungsstufe vor der Strafe (kein Satz, nur Hinweis).

**Annahmen und Lesarten:** (1) In § 1 Abs 1a bezieht das Modell die Rundung auf den
Änderungsbetrag (die Differenz je halber Stunde), nicht auf den neuen Tarif; „Teilbeträge“ lässt
beides zu. Keine Rechtsprechung dazu gefunden. (2) Die Abgabe selbst (Tarif je Zeiteinheit, Dauer,
Gebührenzonen) steht in der Parkometerabgabeverordnung des Gemeinderats, die im RIS-Landesrecht nicht
steht (nur im Amtsblatt der Stadt Wien Nr. 51/2005 in der Fassung Nr. 41/2024 laut § 2 W-ANOP).
Das Modell nimmt den Tarif und die Zeiteinheit als **Parameter**; die Berechnung `abgabeCent` rechnet
jede angefangene Einheit voll (Annahme, nicht im Gesetz). (3) Die Tatbestände und Beträge der
Anonymverfügung stehen in der Anlage zu W-ANOP (im RIS nur als PDF); sie sind Parameter
(`durchVerordnungBestimmt`, Betrag).

## Nicht modelliert

* § 1 Abs 1 (Ermächtigung zur Abgabe für kurzes Halten), Abs 3 (formlose Zahlungsaufforderung), § 3
  (Kontrolleinrichtungen), § 5a Abs 1 bis 6 und 8 bis 13 (Datenschutz der Kennzeichenerfassung,
  Löschfristen, Evaluierung, Test), § 5 Abs 2, §§ 6 bis 10, die Pauschalierungsrichtlinien.
* Die Fristberechnung der Auskunftsfrist: „zwei Wochen“ sind 14 Tage; eine Verschiebung bei Fristende
  am Samstag, Sonntag oder Feiertag (AVG § 33 Abs 2, ZustG) ist nicht modelliert.
* Verschulden und Ungehorsamsdelikt, Strafbemessung im Rahmen, Verjährung, das ordentliche Verfahren
  (siehe `VStG/Strafverfahren.lean`), Kurzparkzonen nach § 25 StVO (kein StVO-Modul dazu).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrParkG.Parkometer

open AustrianLawLean.VStG

/-! ## Strafen (§ 4) -/

/-- Die Delikte des § 4 Parkometergesetz 2006. -/
inductive Delikt where
  /-- § 4 Abs 1: Hinterziehung oder fahrlässige Verkürzung der Abgabe. -/
  | abgabeVerkuerzt
  /-- § 4 Abs 2: Übertretung der Auskunftspflicht nach § 2. -/
  | auskunftVerletzt
  /-- § 4 Abs 3: sonstige Übertretungen der Gebote und Verbote. -/
  | sonstigeGebote
  deriving DecidableEq, Repr

/-- § 4 Abs 1 bis 3: Höchstbetrag der Geldstrafe in Euro. -/
def hoechststrafe : Delikt → Nat
  | .abgabeVerkuerzt => 730
  | .auskunftVerletzt => 730
  | .sonstigeGebote => 240

/-- § 4 Abs 4: Bei Übertretungen nach Abs 1 und 3 (nicht Abs 2) kann mit Organstrafverfügung eine
    Geldstrafe bis 90 Euro eingehoben werden. Dazu verlangt § 50 Abs 1 VStG die Wahrnehmung durch ein
    ermächtigtes Organ (hier: dienstliche Wahrnehmung der „besonders ermächtigten Organe des
    Magistrats“, § 5 Abs 1) und eine durch Verordnung bestimmte Tat. -/
def organstrafverfuegung (d : Delikt) (betragEuro : Nat)
    (durchVerordnungBestimmt organErmaechtigt : Bool) : Bool :=
  decide (d ≠ .auskunftVerletzt) &&
    Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung durchVerordnungBestimmt
      organErmaechtigt betragEuro

/-- Anonymverfügung nach § 49a VStG für einen in der Anlage zu W-ANOP bestimmten Tatbestand mit
    festgesetztem Betrag; der Betrag darf die Höchststrafe des Delikts nicht übersteigen. -/
def anonymverfuegung (d : Delikt) (betragEuro : Nat) (inAnlageZuWANOP : Bool) : Bool :=
  decide (betragEuro ≤ hoechststrafe d) &&
    Strafverfahren.anonymverfuegungMoeglich .dienstlicheWahrnehmung inAnlageZuWANOP betragEuro

/-- § 4 Abs 5: Eine technische Sperre ist nur möglich, wenn beide Voraussetzungen vorliegen: die
    Strafverfolgung des Lenkers ist offenbar unmöglich oder wesentlich erschwert (Z 1) und es
    handelt sich um mehrfache Übertretungen in zeitlichem Zusammenhang (Z 2). -/
def sperreMoeglich (verfolgungErschwert mehrfachImZusammenhang : Bool) : Bool :=
  verfolgungErschwert && mehrfachImZusammenhang

/-! ## Auskunft (§ 2) -/

/-- Wie die Behörde die Auskunft verlangt. -/
inductive Aufforderung where
  | muendlich
  | schriftlich
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Frist in Tagen nach Zustellung; `none` heißt „unverzüglich“ (nicht in Tagen
    messbar). Zwei Wochen sind im Modell 14 Tage. -/
def auskunftsfrist : Aufforderung → Option Nat
  | .muendlich => none
  | .schriftlich => some 14

/-- § 2 Abs 2: Die Auskunft ist rechtzeitig, wenn sie bei mündlicher Aufforderung unverzüglich
    (Eingabe) erteilt wurde, bei schriftlicher binnen 14 Tagen nach Zustellung. -/
def auskunftRechtzeitig (a : Aufforderung) (unverzueglich : Bool) (tageNachZustellung : Nat) : Bool :=
  match auskunftsfrist a with
  | none => unverzueglich
  | some f => decide (tageNachZustellung ≤ f)

/-- Der Inhalt einer Auskunft. -/
inductive Auskunft where
  /-- Eine bestimmte physische Person wird genannt (Name und Anschrift, § 2 Abs 2). -/
  | person
  /-- Es wird mitgeteilt, das Fahrzeug einer Gesellschaft überlassen zu haben. -/
  | gesellschaft
  /-- Zwei oder mehrere bestimmt bezeichnete Personen werden genannt. -/
  | mehrerePersonen
  /-- Es wird mitgeteilt, das Fahrzeug niemandem überlassen zu haben. -/
  | niemandemUeberlassen
  deriving DecidableEq, Repr

/-- VwGH Ra 2014/17/0032 `.L02` und `.L03`: Genügt die Auskunft dem § 2 Abs 1? Eine physische
    Person ja; eine Gesellschaft und mehrere Personen nein; „niemandem überlassen“ nur, wenn der
    Zulassungsbesitzer selbst eine natürliche Person ist. -/
def auskunftGenuegt (zulassungsbesitzerNatuerlich : Bool) : Auskunft → Bool
  | .person => true
  | .gesellschaft => false
  | .mehrerePersonen => false
  | .niemandemUeberlassen => zulassungsbesitzerNatuerlich

/-! ## Kontrolle durch Kennzeichenerfassung (§ 5a Abs 7) -/

/-- § 5a Abs 7 Satz 1: Ein Kontrollauftrag kann nur übermittelt werden, wenn weder eine gültige
    Pauschalierungsvereinbarung noch ein gültiger elektronischer Parkschein vorliegt. -/
def kontrollauftragMoeglich (gueltigeParkschein gueltigePauschalierung : Bool) : Bool :=
  !gueltigeParkschein && !gueltigePauschalierung

/-! ## Wertanpassung (§ 1 Abs 1a) -/

/-- § 1 Abs 1a Satz 2 und 3: Rundung eines Änderungsbetrags in Cent auf Schritte von 5 Cent: Rest
    0, 1, 2 (modulo 5) wird abgerundet, Rest 3, 4 aufgerundet. -/
def rundeAuf5 (cent : Nat) : Nat :=
  if cent % 5 ≤ 2 then cent - cent % 5 else cent - cent % 5 + 5

/-- § 1 Abs 1a Satz 1: Die Anpassung wird nur vorgenommen, wenn sich eine Änderung von mindestens
    5 Cent je halber Stunde ergibt; dann um den gerundeten Betrag (Lesart, siehe Kopf). -/
def neuerTarif (alt : Nat) (steigt : Bool) (aenderungCent : Nat) : Nat :=
  if aenderungCent < 5 then alt
  else if steigt then alt + rundeAuf5 aenderungCent
  else alt - rundeAuf5 aenderungCent

/-- Parameter: Tarif und Zeiteinheit aus der Parkometerabgabeverordnung (nicht im RIS). -/
structure Tarif where
  /-- Abgabe in Cent je Einheit. -/
  centJeEinheit : Nat
  /-- Länge einer Einheit in Minuten (Parameter, etwa 30: „halbe Stunde“ in § 1 Abs 1a). -/
  einheitMinuten : Nat

/-- Abgabe in Cent für eine Abstelldauer in Minuten: jede angefangene Einheit voll (Annahme). -/
def abgabeCent (t : Tarif) (dauerMinuten : Nat) : Nat :=
  t.centJeEinheit * ((dauerMinuten + t.einheitMinuten - 1) / t.einheitMinuten)

/-! ## Beispiele (alle Ausgänge) -/

/-- Organstrafverfügung: 90 Euro ja, 91 Euro nein, Auskunftsverletzung nein, ohne ermächtigtes Organ
    nein. -/
example :
    organstrafverfuegung .abgabeVerkuerzt 90 true true = true ∧
    organstrafverfuegung .abgabeVerkuerzt 91 true true = false ∧
    organstrafverfuegung .sonstigeGebote 50 true true = true ∧
    organstrafverfuegung .auskunftVerletzt 50 true true = false ∧
    organstrafverfuegung .abgabeVerkuerzt 50 true false = false := by
  decide

/-- Anonymverfügung: nur bei in W-ANOP bestimmtem Tatbestand, höchstens 365 Euro und höchstens
    Höchststrafe. -/
example :
    anonymverfuegung .abgabeVerkuerzt 365 true = true ∧
    anonymverfuegung .abgabeVerkuerzt 366 true = false ∧
    anonymverfuegung .sonstigeGebote 250 true = false ∧
    anonymverfuegung .abgabeVerkuerzt 50 false = false := by
  decide

/-- Sperre nur mit beiden Voraussetzungen. -/
example : sperreMoeglich true true = true ∧ sperreMoeglich true false = false ∧
    sperreMoeglich false true = false ∧ sperreMoeglich false false = false := by
  decide

/-- Auskunft: schriftlich 14 Tage ja, 15 Tage nein; mündlich unverzüglich ja oder nein. -/
example :
    auskunftRechtzeitig .schriftlich false 14 = true ∧
    auskunftRechtzeitig .schriftlich true 15 = false ∧
    auskunftRechtzeitig .muendlich true 99 = true ∧
    auskunftRechtzeitig .muendlich false 0 = false := by
  decide

/-- Auskunftsinhalte: Person genügt, Gesellschaft und mehrere Personen nicht, „niemandem“ nur für
    natürliche Personen als Zulassungsbesitzer. -/
example :
    auskunftGenuegt true .person = true ∧ auskunftGenuegt true .gesellschaft = false ∧
    auskunftGenuegt true .mehrerePersonen = false ∧
    auskunftGenuegt true .niemandemUeberlassen = true ∧
    auskunftGenuegt false .niemandemUeberlassen = false := by
  decide

/-- Kontrollauftrag nur ohne Parkschein und ohne Pauschalierung. -/
example : kontrollauftragMoeglich false false = true ∧ kontrollauftragMoeglich true false = false ∧
    kontrollauftragMoeglich false true = false := by
  decide

/-- Wertanpassung: Änderung 4 Cent: nichts; 5 Cent: 5; 7 Cent: 5; 8 Cent: 10; 3 Cent unter dem
    Schwellenwert: nichts; Senkung um 8 Cent. -/
example :
    neuerTarif 250 true 4 = 250 ∧ neuerTarif 250 true 5 = 255 ∧ neuerTarif 250 true 7 = 255 ∧
    neuerTarif 250 true 8 = 260 ∧ neuerTarif 250 false 8 = 240 ∧ neuerTarif 250 false 3 = 250 := by
  decide

/-- Abgabe: Tarif 250 Cent je 30 Minuten (Beispielwert, nicht aus dem RIS): 31 Minuten kosten zwei
    Einheiten. -/
example : abgabeCent ⟨250, 30⟩ 31 = 500 ∧ abgabeCent ⟨250, 30⟩ 30 = 250 ∧
    abgabeCent ⟨250, 30⟩ 0 = 0 := by
  decide

/-! ## Sätze -/

/-- Befund: Eine Organstrafverfügung ist nie wegen einer Auskunftsverletzung möglich. -/
theorem organ_nicht_fuer_auskunft (b : Nat) (v o : Bool) :
    organstrafverfuegung .auskunftVerletzt b v o = false := by
  simp [organstrafverfuegung]

/-- Befund: Ein Betrag, der mit Organstrafverfügung eingehoben werden kann, liegt bei jedem Delikt
    unter dessen Höchststrafe (höchstens 90 Euro, die niedrigste Höchststrafe ist 240 Euro). -/
theorem organ_unter_hoechststrafe (d : Delikt) (b : Nat) (v o : Bool)
    (h : organstrafverfuegung d b v o = true) : b ≤ 90 ∧ b ≤ hoechststrafe d := by
  have h' : b ≤ 90 := by
    unfold organstrafverfuegung Strafverfahren.organstrafverfuegungMoeglich at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.2.1.2
  refine ⟨h', ?_⟩
  cases d <;> simp [hoechststrafe] <;> omega

/-- Befund: Eine technische Sperre gibt es nur, wenn beide Voraussetzungen vorliegen. -/
theorem sperre_nur_mit_beiden (a b : Bool) (h : sperreMoeglich a b = true) : a = true ∧ b = true := by
  simpa [sperreMoeglich] using h

/-- Befund: Schriftlich gibt es für die Auskunft genau zwei Wochen nach Zustellung, nicht länger. -/
theorem auskunft_schriftlich (t : Nat) (u : Bool) :
    auskunftRechtzeitig .schriftlich u t = true ↔ t ≤ 14 := by
  simp [auskunftRechtzeitig, auskunftsfrist]

/-- Äquivalenz mit dem Gesetzestext (§ 1 Abs 1a Satz 3): Rest 0 bis 2 modulo 10 auf die vorigen
    10 Cent, 3 und 4 auf die nächsten 5, 5 bis 7 auf die vorigen 5, 8 und 9 auf die nächsten 10
    (jeweils „Teilbeträge“ von weniger als 3, mindestens 3, weniger als 8, mindestens 8 Cent). -/
theorem rundeAuf5_wie_gesetz (x : Nat) :
    rundeAuf5 x =
      if x % 10 < 3 then x - x % 10
      else if x % 10 < 5 then x - x % 10 + 5
      else if x % 10 < 8 then x - x % 10 + 5
      else x - x % 10 + 10 := by
  unfold rundeAuf5
  repeat' split
  all_goals omega

/-- Befund: Ändert sich der Tarif um weniger als 5 Cent, bleibt er unverändert. -/
theorem anpassung_unter_5_cent (alt : Nat) (s : Bool) {d : Nat} (h : d < 5) :
    neuerTarif alt s d = alt := by
  simp [neuerTarif, h]

/-- Befund: Die Abgabe wächst mit der Abstelldauer (bei gleichem Tarif nie weniger). -/
theorem abgabe_monoton (t : Tarif) (h : 0 < t.einheitMinuten) {a b : Nat} (hab : a ≤ b) :
    abgabeCent t a ≤ abgabeCent t b := by
  unfold abgabeCent
  apply Nat.mul_le_mul_left
  apply Nat.div_le_div_right
  omega

end AustrianLawLean.WrParkG.Parkometer
