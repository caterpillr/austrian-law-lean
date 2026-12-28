import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Tagesbetreuungsgesetz – WTBG (Begriff, Anzeige, Inklusion, Widerruf, Bewilligung)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000265, abgerufen am 28. Dezember 2026
(letzte Änderung LGBl. Nr. 29/2024). Dokumentnummern (LWI…): § 1 LWI40012541 (ab 3. 3. 2018),
§ 3 LWI40015668 und § 3b LWI40015669 (ab 10. 12. 2022), § 4 LWI40012544 (ab 3. 3. 2018),
§ 6a LWI40016946 (ab 22. 10. 2024), § 8 LWI40016944 (ab 22. 10. 2024).

§ 1 Abs 1 WTBG (Wortlaut, Auszug): „Tagesbetreuung ist die entgeltliche und regelmäßige Betreuung von
Minderjährigen bis zum vollendeten 16. Lebensjahr (Tageskinder) für einen Teil des Tages, soweit 1. sie von
anderen als bis zum dritten Grad Verwandten oder Verschwägerten oder in einer eingetragenen Partnerschaft
lebenden Person, von Wahleltern oder anderen mit der Pflege und Erziehung betrauten Personen durchgeführt
wird, 2. sie nicht unter das Wiener Kindergartengesetz […] fällt, 3. […] oder 4. […]“

§ 3 Abs 1 WTBG (Wortlaut): „Die Bewilligung ist zu erteilen, wenn 1. die in diesem Gesetz und in der Verordnung
(§ 5) enthaltenen Anforderungen erfüllt werden, und 2. weder bei der Rechtsträgerin oder dem Rechtsträger der
Kindergruppe noch deren Organen Gründe vorliegen, die das Wohl des Tageskindes gefährden.“

§ 3b Abs 1 Z 5 WTBG (Wortlaut, Auszug): „[…] die Tagesbetreuung während der letzten sechs Monate nicht ausgeübt
wurde […]“ (Widerruf der Bewilligung).

§ 4 Abs 1 WTBG (Wortlaut, Auszug): „Jede die Dauer von zwei Monaten überschreitende oder dauernde Beendigung der
Tagesbetreuung […] ist dem Magistrat […] unverzüglich anzuzeigen.“

§ 6a Abs 1 und 2 WTBG (Wortlaut, Auszug): „[…] ist die Betreuung von bis zu zwei solcher Kinder zulässig […]
binnen 14 Tagen nachdem sie oder er von der Diagnose nach ICD 10 oder ICD 11 sowie dem erhöhten Betreuungsbedarf
Kenntnis erlangt, bei der Behörde anzuzeigen.“

§ 6a Abs 3 WTBG (Wortlaut, Auszug): „Für jedes Kind ist ein individueller Entwicklungs- und Teilhabeplan binnen
drei Monaten ab Anzeige bei der Behörde vorzulegen. Diese Frist kann einmalig von der Behörde verlängert werden […]“

§ 8 Abs 1 WTBG (Wortlaut, Auszug): „[…] mit einer Geldstrafe bis zu EUR 2.100,-- zu bestrafen […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Modell gibt die Fassung vom 28. Dezember 2026 wieder, wie sie im RIS mit dem Datum ihres Inkrafttretens je
Paragraph steht (§ 1 und § 4 ab 3. März 2018, § 3 und § 3b ab 10. Dezember 2022, § 6a ab 22. Oktober 2024). Ältere
Fassungen sind nicht abgefragt und nicht modelliert; für Sachverhalte vor diesen Daten gilt das Modell nicht. Die
Übergangsbestimmungen des § 11 (Bewilligungen nach dem Wiener Jugendwohlfahrtsgesetz 1990, Antragsfristen 2001 bis
2004) sind nicht modelliert.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Betreuung durch Verwandte ist keine Tagesbetreuung, auch wenn sie gegen Entgelt und regelmäßig erfolgt.**
  Nach § 1 Abs 1 Z 1 fallen Verwandte bis zum dritten Grad, Verschwägerte, Partner im Haushalt, Wahleltern und
  betraute Personen nicht darunter (Lesart „von anderen als …“; `verwandte_keine_tagesbetreuung`).
* **Tageskind ist, wer zu Monatsbeginn noch nicht 16 Jahre alt ist.** Der Wortlaut „bis zum vollendeten 16.
  Lebensjahr“ wird als Grenze vor der Vollendung gelesen (Lesart; `tageskind_grenze`).
* **Die Anzeige von Beendigungen gilt erst nach mehr als zwei Monaten.** Bei dauerhafter Beendigung ist jede
  Beendigung anzuzeigen (`beendigung_grenze`).
* **Inklusion ist nur für höchstens zwei Kinder und mit Anzeige binnen 14 Tagen gedeckt**
  (`inklusion_zwei_kinder`); der Entwicklungsplan braucht drei Monate, eine Verlängerung ist ein Ermessen
  der Behörde und nicht im Modell.
* **Sechs Monate ohne Betreuung zwingen zum Widerruf** (§ 3b Abs 1 Z 5; `widerruf_sechs_monate`).
* **Ob die Bewilligung zu erteilen ist, hängt bei der Wohlgefährdung an einer Wertung.** Ist die Gefährdung
  offen, bleibt auch die Bewilligung offen (`bewilligung_wertung`).

## Nicht modelliert

* **Bildungsplan, Kinderschutzkonzept und Verordnung** (§§ 1a bis 1c, § 5; Anlagen 1 bis 4 sind PDF): Anforderungen
  nach der Verordnung sind eine Eingabe, nicht ausgeführt.
* **Gründe nach § 3 Abs 2** (Erkrankungen, Verurteilungen, Vormerkungen): Beispielliste, keine eigene Rechtsfolge;
  die Wertung „Wohl gefährdet“ fasst sie zusammen.
* **Insolvenz** (§ 3 Abs 3, Versagung der Bewilligung): nicht modelliert; § 3b Abs 1 Z 6 (Widerruf) ist als `widerrufWegenInsolvenz` modelliert.
* **Mängel mit Gefahr für Leben oder Gesundheit und Fristen zur Behebung** (§ 3b Abs 1 Z 1 bis 4): Ermessen des
  Magistrats, nicht im Modell.
* **Aufschiebende Wirkung der Beschwerde** (§ 3b Abs 2, § 6a Abs 4): nicht geprüft.
* **Strafbestimmungen** (§ 8): Geldstrafe bis 2 100 Euro (`Rahmen`), ohne Verfolgungsverjährung. Das allgemeine
  Verwaltungsstrafrecht (VStG § 31, Verjährung ein Jahr) ist in diesem Paket nicht geprüft.
* **Abgabenbefreiung** (§ 9), **Vollziehung** (§ 10), **Datenverarbeitung** (§ 7a), **Aufsicht** (§ 7), **Meldepflicht
  bei Verdacht** (§ 4 Abs 2): ohne Frist oder ohne Betrag.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WienTBG.Tagesbetreuung

open AustrianLawLean.Grundlagen.Wertung

/-- § 1 Abs 1: Tageskind ist, wer zu Monatsbeginn unter 16 Jahre alt ist (192 vollendete Monate
sind die Grenze). Lesart: „bis zum vollendeten 16. Lebensjahr“ endet mit der Vollendung. -/
def alterTageskind (vollendeteMonate : Nat) : Bool := decide (vollendeteMonate < 192)

/-- Die Tatsachen einer Betreuung nach § 1 Abs 1 (Pflichtangaben). -/
structure Betreuung where
  /-- Vollendete Monate des Kindes zu Beginn der Betreuung. -/
  alterMonate : Nat
  /-- § 1 Abs 1: entgeltlich. -/
  entgeltlich : Bool
  /-- § 1 Abs 1: regelmäßig. -/
  regelmaessig : Bool
  /-- § 1 Abs 1: für einen Teil des Tages. -/
  teilDesTages : Bool
  /-- § 1 Abs 1 Z 1: durch Verwandte bis zum dritten Grad, Verschwägerte, Partner im Haushalt, Wahleltern
  oder betraute Personen. -/
  durchAusgeschlossenePerson : Bool
  /-- § 1 Abs 1 Z 2 bis 4: Kindergarten nach dem WKGG, Übungskindergarten, Pflichtschule. -/
  durchAnderesRecht : Bool

/-- § 1 Abs 1: die Betreuung ist Tagesbetreuung nach diesem Gesetz (festgestellt). -/
def istTagesbetreuungFestgestellt (b : Betreuung) : Bool :=
  alterTageskind b.alterMonate && b.entgeltlich && b.regelmaessig && b.teilDesTages
    && !b.durchAusgeschlossenePerson && !b.durchAnderesRecht

/-- § 4 Abs 1: anzeigepflichtig sind dauernde Beendigungen und solche, die länger als zwei Monate
dauern. `monate`: Dauer in ganzen Monaten. -/
def beendigungAnzeigepflichtig (monate : Nat) (dauernd : Bool) : Bool :=
  dauernd || decide (2 < monate)

/-- § 6a Abs 1 und 2: Inklusion ist gedeckt, wenn höchstens zwei solcher Kinder betreut werden und die
Anzeige binnen 14 Tagen nach Kenntnis erfolgt. -/
def inklusionGedeckt (anzahlKinder tageBisAnzeige : Nat) : Bool :=
  decide (anzahlKinder ≤ 2) && decide (tageBisAnzeige ≤ 14)

/-- § 6a Abs 3: der Entwicklungs- und Teilhabeplan ist binnen drei Monaten ab Anzeige vorzulegen. -/
def entwicklungsplanRechtzeitig (monateBisVorlage : Nat) : Bool := decide (monateBisVorlage ≤ 3)

/-- § 3b Abs 1 Z 5: Widerruf, wenn die Tagesbetreuung während der letzten sechs Monate nicht ausgeübt
wurde (Lesart: sechs volle Monate ohne Ausübung). -/
def widerrufWegenNichtAusuebung (monateOhneAusuebung : Nat) : Bool :=
  decide (6 ≤ monateOhneAusuebung)

/-- § 3b Abs 1 Z 6: Widerruf bei eröffnetem Insolvenzverfahren oder bei fehlendem kostendeckendem Vermögen. -/
def widerrufWegenInsolvenz (eroeffnet mangelsVermoegen : Bool) : Bool :=
  eroeffnet || mangelsVermoegen

/-- § 3 Abs 1: die Bewilligung ist zu erteilen, wenn die Anforderungen erfüllt sind (Z 1) und keine Gründe
für eine Wohlgefährdung vorliegen (Z 2). Die Wohlgefährdung ist eine Wertung: `ja` verhindert die
Bewilligung, `offen` lässt sie offen. -/
def bewilligung (anforderungenErfuellt : Bool) (wohlGefaehrdet : Wertung) : Wertung :=
  if anforderungenErfuellt then
    (match wohlGefaehrdet with
     | .ja => .nein
     | .nein => .ja
     | .offen => .offen)
  else .nein

/-- Datum als Zahl Jahr·10000 + Monat·100 + Tag, für den Vergleich mit dem Inkrafttreten. -/
def datumKey (jahr monat tag : Nat) : Nat := jahr * 10000 + monat * 100 + tag

/-- Stichtag: § 1 gilt laut RIS ab 3. März 2018; vor diesem Tag keine Aussage. -/
def istTagesbetreuungAm (stichtag : Nat) (b : Betreuung) : Option Bool :=
  if stichtag < datumKey 2018 3 3 then none else some (istTagesbetreuungFestgestellt b)

/-- Stichtag: § 6a gilt laut RIS ab 22. Oktober 2024; vor diesem Tag keine Aussage. -/
def inklusionAm (stichtag anzahlKinder tageBisAnzeige : Nat) : Option Bool :=
  if stichtag < datumKey 2024 10 22 then none
  else some (inklusionGedeckt anzahlKinder tageBisAnzeige)

/-! ## Sätze und Beispiele -/

/-- § 1 Abs 1 Z 1: Betreuung durch Verwandte bis zum dritten Grad ist keine Tagesbetreuung, auch wenn sie
entgeltlich und regelmäßig ist. -/
theorem verwandte_keine_tagesbetreuung :
    istTagesbetreuungFestgestellt ⟨180, true, true, true, true, false⟩ = false := by decide

/-- Beispiel: entgeltliche, regelmäßige Betreuung eines Kindes von fünf Jahren für einen Teil des Tages durch
eine fremde Person ist Tagesbetreuung. -/
example : istTagesbetreuungFestgestellt ⟨60, true, true, true, false, false⟩ = true := by decide

/-- § 1 Abs 1: das Kind ist 191 Monate alt, also noch Tageskind; mit 192 Monaten nicht mehr. -/
theorem tageskind_grenze : alterTageskind 191 = true ∧ alterTageskind 192 = false := by decide

/-- § 4 Abs 1: zwei Monate Beendigung sind nicht anzeigepflichtig, drei Monate sind es, und jede dauernde
Beendigung ist es. -/
theorem beendigung_grenze : beendigungAnzeigepflichtig 2 false = false ∧
    beendigungAnzeigepflichtig 3 false = true ∧ beendigungAnzeigepflichtig 1 true = true := by decide

/-- § 6a Abs 1 und 2: zwei Kinder mit rechtzeitiger Anzeige sind gedeckt, drei Kinder oder eine Anzeige am
15. Tag nicht. -/
theorem inklusion_zwei_kinder : inklusionGedeckt 2 14 = true ∧ inklusionGedeckt 3 14 = false ∧
    inklusionGedeckt 2 15 = false := by decide

/-- § 3b Abs 1 Z 5: fünf Monate ohne Ausübung sind kein Widerrufsgrund, sechs Monate sind es. -/
theorem widerruf_sechs_monate : widerrufWegenNichtAusuebung 5 = false ∧
    widerrufWegenNichtAusuebung 6 = true := by decide

/-- § 3b Abs 1 Z 6: fehlendes kostendeckendes Vermögen ist für den Widerruf dem eröffneten Verfahren gleichgestellt. -/
theorem widerruf_insolvenz_mangels : widerrufWegenInsolvenz false true = true := by decide

/-- § 3 Abs 1: bei offener Wohlgefährdung bleibt die Bewilligung offen; bei einer Gefährdung wird sie versagt,
bei keiner erteilt. -/
theorem bewilligung_wertung : bewilligung true .offen = .offen ∧ bewilligung true .ja = .nein ∧
    bewilligung true .nein = .ja := by decide

/-- § 3 Abs 1 Z 1: fehlen die Anforderungen, wird nicht bewilligt, auch wenn keine Gefährdung vorliegt. -/
example : bewilligung false .nein = .nein := by decide

/-- Stichtag: § 1 vor dem 3. März 2018 keine Aussage; § 6a vor dem 22. Oktober 2024 keine Aussage, danach zwei Kinder. -/
theorem stichtage_wtbg : istTagesbetreuungAm (datumKey 2018 3 2) ⟨60, true, true, true, false, false⟩ = none ∧
    inklusionAm (datumKey 2024 10 21) 2 14 = none ∧ inklusionAm (datumKey 2024 10 22) 2 14 = some true := by decide

end AustrianLawLean.WienTBG.Tagesbetreuung

-- Modultabelle: § 1 Abs 1, § 3 Abs 1, § 3b Abs 1 Z 5 und Z 6, § 4 Abs 1, § 6a Abs 1 bis 3 WTBG | `istTagesbetreuungFestgestellt`, `inklusion_zwei_kinder`, `widerruf_sechs_monate`, `bewilligung_wertung`
