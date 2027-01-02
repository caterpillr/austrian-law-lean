import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage

/-!
# Wiener Petitionsgesetz: Voraussetzungen, Unterstützung und Behandlung einer Petition (Art. I §§ 1, 3 und Art. II)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der Fassung vom 2. Jänner 2027 (Gesetzesnummer `20000324`, „Petitionen in Wien“). Dokumentnummern: Art. I § 1
`LWI40015597` (seit 1. 1. 2023; davor `LWI40010009` vom 16. 7. 2014 bis 31. 12. 2022 und `LWI40006173` vom 22. 1. 2013 bis 15. 7. 2014),
Art. I § 3 `LWI40015599` (seit 1. 1. 2023; davor `LWI40010011` bis 31. 12. 2022 und `LWI40006175` bis 15. 7. 2014), Art. II `LWI40006177`
(seit 22. 1. 2013), Art. III `LWI40010013` (seit 16. 7. 2014). Zitate (wörtlich, RIS):

* **Art. I § 1 Abs 1:** „Petitionen, die 1. von mindestens 500 Personen unterfertigt sind, die zum Zeitpunkt des Einlangens der Unterfertigung
  beim Magistrat das 16. Lebensjahr vollendet und im Gebiet der Stadt Wien ihren Hauptwohnsitz haben, und 2. eine Angelegenheit der Verwaltung
  der Gemeinde einschließlich der Bezirke betreffen, sind von dem für Petitionen zuständigen Gemeinderatsausschuss (Petitionsausschuss) zu
  behandeln.“ (Der Satz hat einen Schlussteil, der für beide Punkte gilt.)
* **Art. I § 1 Abs 5:** „Die Abgabe von Unterstützungserklärungen ist bis zum Ablauf eines Jahres ab der Veröffentlichung einer eingebrachten
  Petition im Internet möglich.“
* **Art. I § 3 Abs 1:** „Der Petitionsausschuss kann, auch wenn noch keine 500 Personen die Petition unterstützt haben, darüber entscheiden, ob
  die Petition die Voraussetzung nach § 1 Abs. 1 Z 2 erfüllt.“
* **Art. I § 3 Abs 3:** „… Kommt die einbringende Person oder eine von ihr benannte Vertretung einer entsprechenden Einladung nicht nach, ist der
  Petitionsausschuss nicht verpflichtet, die Petition weiter zu behandeln; auf diese Rechtsfolge ist in der Einladung hinzuweisen.“
* **Art. II:** „Für Petitionen, die die Voraussetzungen nach Art. I § 1 Abs. 1 Z 1 erfüllen und eine Angelegenheit der Gesetzgebung oder Verwaltung
  des Landes Wien zum Inhalt haben, gilt Art. I mit der Maßgabe sinngemäß, dass … die Landesregierung … und … dem Landtag zu berichten ist.“
* **Art. III Abs 2:** „Art. I Z 2 gilt nur für Petitionen, die nach dem Inkrafttreten dieses Gesetzes eingebracht werden.“

Rechtsprechung: „Petitionsausschuss“ hat beim Lvwg 2 Treffer, die nicht dieses Gesetz betreffen, beim Vfgh keinen; „Petition UND Wien“ beim
Vfgh 3 Treffer aus den Jahren 1961 bis 1970, beim Vwgh keinen, beim Lvwg 23, von denen keiner das Wiener Petitionsgesetz anwendet (Kopf der
Arbeitsmappe, Prüfblatt Abschnitt 3).

## Geltungsbeginn

Das Modul rechnet mit der Fassung seit dem 1. Jänner 2023 (Art. I §§ 1 und 3). Für Unterschriften, die davor beim Magistrat einlangen, gibt
`unterzeichnerGueltig` `offen` aus, weil die Fassungen von 2013 und 2014 nicht geprüft sind. Art. III Abs 2 verweist auf „Art. I Z 2“ des
Ursprungsgesetzes. Welche Bestimmung der heutigen Fassung das ist, sagt der Text nicht; das Modell rechnet es deshalb nicht (siehe `Nicht modelliert`).

## Befunde

* **Das Alter zählt zum Zeitpunkt des Einlangens beim Magistrat, nicht zum Tag der Unterschrift (`unterzeichnerGueltig`).** Maßgeblich ist das
  Einlangen (Abs 1 Z 1). Eine Person, die am 15. 6. 2026 sechzehn wird, zählt an einem Einlangen am 14. 6. 2026 nicht.
* **Der Hauptwohnsitz in Wien ist eine Tatsache; eine Unterschrift mit Nebenwohnsitz zählt nicht (Z 1).** Die Eingabe ist eine Pflichtangabe.
* **Das Quorum ist 500, eine Anzahl gültiger Unterschriften (`petitionAusschussPflicht`).** Der Ausschuss muss die Petition behandeln, wenn
  beide Punkte erfüllt sind (Z 1 und Z 2); die Zahl allein reicht nicht. Der Schlussteil gilt für beide.
* **Die Zulässigkeit kann der Ausschuss auch vor 500 Unterschriften feststellen (§ 3 Abs 1).** Dann ist das Ergebnis nicht `nein`, sondern
  offen, denn das Modell weiß nicht, was der Ausschuss beschließt. Das Modell rechnet das nicht (siehe `Nicht modelliert`).
* **Einladung ohne Erscheinen beendet die Pflicht (`weiterbehandlungPflicht`).** Die Einladung muss den Hinweis auf die Rechtsfolge enthalten;
  fehlt er, ist die Pflicht nicht beendet (`offen`), denn der Text sagt nur, dass der Hinweis gegeben werden muss.
* **Die Unterstützung endet ein Jahr nach der Veröffentlichung (`unterstuetzungFrist`).** Zählweise als Lesart: der Jahrestag ist der letzte
  Tag, wie bei § 32 Abs 2 AVG; der Text sagt dazu nichts. Am Jahrestag ist das Ergebnis `offen`, davor `ja`, danach `nein`. Für den
  29. Februar gilt die Klemmregel (`Datum.plusJahre`), auch das ist eine Lesart.
* **Art. II: Landesangelegenheit, Landesregierung (`zustaendigeStelle`).** Betrifft die Petition eine Angelegenheit des Landes, gehen die
  Empfehlungen an das Land, und der Bericht geht an den Landtag. Ist die Zuständigkeit ungeklärt, bleibt das Ergebnis `offen`.

**Annahmen (Lesarten):**
(1) Ein Lebensjahr ist vollendet am Jahrestag der Geburt (`Datum.plusJahre … 16 ≤ Einlangen`).
(2) Die Unterstützungsfrist „ein Jahr“ endet am Jahrestag der Veröffentlichung, nicht am Tag davor (Lesart, Analogie zu § 32 Abs 2 AVG).

## Nicht modelliert

@nicht-modelliert p1/abs2: Form der Einbringung (Papier, elektronisch mit Bürgerkarte oder E-ID, Originalunterschrift) ist nicht geprüft
@nicht-modelliert p1/abs3: Veröffentlichung der Voraussetzungen für Online-Einbringung; keine Rechtsfolge im Modell
@nicht-modelliert p1/abs4: Veröffentlichung der Petition im Internet und personenbezogener Daten; Datenschutz nicht geprüft
@nicht-modelliert p2/abs1: Weiterleitung durch die amtsführende Stadträtin mit begründeter Empfehlung; Zuständigkeit nicht geprüft
@nicht-modelliert p2/abs2: Zusammensetzung des Petitionsausschusses nach § 50 der Wiener Stadtverfassung
@nicht-modelliert p3/abs1: Vorabentscheidung des Ausschusses über die Zulässigkeit ohne Quorum; das Ergebnis des Beschlusses ist nicht bekannt und wird nicht berechnet
@nicht-modelliert p3/abs2: Behandlung ohne Verzug, auch in der sitzungsfreien Zeit; keine Frist im Modell
@nicht-modelliert p3/abs4: Maßnahmen des Ausschusses (Stellungnahmen, Empfehlungen, begründeter Abschluss) sind Entscheidungen, nicht berechnet
@nicht-modelliert p3/abs5: Veröffentlichung der Stellungnahmen; Datenschutz nicht geprüft
@nicht-modelliert p4/abs1: mündliche Erläuterung in öffentlicher Sitzung, Redezeit 10 und 30 Minuten
@nicht-modelliert p4/abs2: Bild- und Tonaufzeichnung nur mit Einwilligung; Datenschutz nicht geprüft
@nicht-modelliert p5/abs1: schriftliche Beantwortung und Veröffentlichung der Protokolle; keine Rechnung
@nicht-modelliert p5/abs2: jährlicher Bericht an den Gemeinderat
@nicht-modelliert art3/abs1: Inkrafttreten am Tag nach der Kundmachung; das Kundmachungsdatum steht nicht im Text, das Modell nimmt kein Datum an
@nicht-modelliert art3/abs2: „Art. I Z 2 gilt nur für Petitionen, die nach dem Inkrafttreten dieses Gesetzes eingebracht werden.“ Welche Bestimmung der heutigen Fassung „Z 2“ meint, sagt der Text nicht; offen, deshalb nicht gerechnet
@nicht-modelliert art3/abs3: Verfassungsbestimmung (Art. II) mit Inkrafttreten am Tag nach der Kundmachung
-/

-- Modultabelle: Art. 1 §§ 1, 3 und Art. 2 Wiener Petitionsgesetz (500 Unterschriften, Hauptwohnsitz, Jahresfrist, Behandlung) | `unterzeichnerGueltig`, `petitionAusschussPflicht`, `unterstuetzungFrist`, `zustaendigeStelle`

namespace AustrianLawLean.WrPetitionen.Voraussetzungen

open AustrianLawLean.Grundlagen

/-- Art. I § 1 Abs 1 Z 1 Wiener Petitionsgesetz: Unterschrift einer Person, die beim Einlangen das 16. Lebensjahr vollendet hat und in Wien
    den Hauptwohnsitz hat. Der Hauptwohnsitz ist eine Tatsache (Eingabe). Stichtag 1. 1. 2023 (Geltungsbeginn der Fassung): davor `offen`.
    @key p1/abs1/z1 -/
def unterzeichnerGueltig (geburt einlangen : Datum) (hauptwohnsitzWien : Bool) : Wertung.Wertung :=
  let stichtag : Datum := ⟨2023, 1, 1⟩
  if Datum.lt einlangen stichtag then .offen
  else if !hauptwohnsitzWien then .nein
  else if Datum.le (Datum.plusJahre geburt 16) einlangen then .ja
  else .nein

/-- Art. I § 1 Abs 1 Z 1: die Zahl der gültigen Unterschriften erreicht 500 (`ja`) oder nicht (`nein`). Die Zahl selbst ist eine Eingabe.
    @key p1/abs1/z1 -/
def quorumErreicht (gueltige : Nat) : Bool :=
  500 ≤ gueltige

/-- Art. I § 1 Abs 1 (mit Schlussteil): Behandlungspflicht des Petitionsausschusses, wenn Z 1 (Quorum) und Z 2 (Verwaltungsangelegenheit
    der Gemeinde) erfüllt sind. Ein festes Versagen entscheidet `nein` (Kleene-Verknüpfung).
    @key p1/abs1/z2
    @key p1/abs1/s1 -/
def petitionAusschussPflicht (gueltige : Nat) (verwaltungsangelegenheit : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und (Wertung.Wertung.ofBool (quorumErreicht gueltige)) verwaltungsangelegenheit

/-- Art. I § 3 Abs 3: nach einer Einladung mit Hinweis bleibt die Pflicht nur, wenn die einbringende Person erscheint oder die Vertretung.
    Ohne Hinweis in der Einladung ist die Rechtsfolge nicht geregelt: `offen`.
    @key p3/abs3 -/
def weiterbehandlungPflicht (einladungMitHinweis : Bool) (erschienen : Wertung.Wertung) : Wertung.Wertung :=
  match erschienen with
  | .ja => .ja
  | _ => if !einladungMitHinweis then .offen
    else match erschienen with
      | .nein => .nein
      | _ => .offen

/-- Art. I § 1 Abs 5: die Unterstützung ist möglich bis zum Ablauf eines Jahres ab der Veröffentlichung. Der Jahrestag der
    Veröffentlichung ist `offen` (Lesart, Kopf); davor `ja`. Danach `nein`, außer der Jahrestag fällt auf einen Samstag, Sonntag oder
    Feiertag: dann ist der nächste Werktag noch möglich (Lesart nach § 33 Abs 2 AVG), also `offen`.
    @key p1/abs5 -/
def unterstuetzungFrist (veroeffentlicht am : Datum) : Wertung.Wertung :=
  let ende := Datum.plusJahre veroeffentlicht 1
  if Datum.lt am ende then .ja
  else if am == ende then .offen
  else if Datum.wochentag ende == 5 || AustrianLawLean.ARG.Feiertage.istSonntag ende || AustrianLawLean.ARG.Feiertage.istFeiertag ende then .offen
  else .nein

/-- Art. II Wiener Petitionsgesetz: betrifft die Petition eine Angelegenheit des Landes (`ja`), geht sie an das Land; `nein` bleibt bei der
    Gemeinde; `offen` bleibt offen.
    @key art2 -/
inductive Zustaendigkeit where
  | gemeinde
  | land
  | offen
  deriving DecidableEq, Repr

def zustaendigeStelle (landesangelegenheit : Wertung.Wertung) : Zustaendigkeit :=
  match landesangelegenheit with
  | .ja => .land
  | .nein => .gemeinde
  | .offen => .offen


/-! ## Beispiele und Sätze -/

/-- Grenze beim Alter (Lesart: Jahrestag der Geburt): geboren am 15. 6. 2010 ist am 15. 6. 2026 sechzehn. Am 14. 6. 2026 noch nicht,
    am 15. 6. 2026 schon (beide Seiten). -/
example : unterzeichnerGueltig ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ true = .nein := by decide
example : unterzeichnerGueltig ⟨2010, 6, 15⟩ ⟨2026, 6, 15⟩ true = .ja := by decide

/-- Hauptwohnsitz ist Pflicht: ein Nebenwohnsitz in Wien zählt nicht, auch wenn die Person alt genug ist. -/
example : unterzeichnerGueltig ⟨2000, 1, 1⟩ ⟨2027, 1, 2⟩ false = .nein := by decide

/-- Vor dem Geltungsbeginn 2023 gibt es keine geprüfte Fassung: `offen`. -/
example : unterzeichnerGueltig ⟨2000, 1, 1⟩ ⟨2022, 12, 31⟩ true = .offen := by decide

/-- Quorum: 499 Unterschriften reichen nicht, 500 reichen (Grenze beider Seiten). -/
example : quorumErreicht 499 = false := by decide
example : quorumErreicht 500 = true := by decide

/-- Feststehend schlägt offen: 499 Unterschriften entscheiden „nein“, auch bei einer offenen Verwaltungsangelegenheit. Beispiel: das
    Quorum fehlt fest, Z 2 ist offen. -/
example : petitionAusschussPflicht 499 .offen = .nein := by decide
example : petitionAusschussPflicht 500 .ja = .ja := by decide
example : petitionAusschussPflicht 500 .offen = .offen := by decide

/-- Jahresfrist (Lesart): veröffentlicht am 2. 1. 2027. Am 1. 1. 2028 ja, am 2. 1. 2028 offen, am 3. 1. 2028 offen (Jahrestag ein Sonntag). -/
example : unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 1⟩ = .ja := by decide
example : unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 2⟩ = .offen := by decide
example : unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 3⟩ = .offen := by decide
/-- Jahrestag ist ein Dienstag (veröffentlicht Montag 4. 1. 2027): am 5. 1. 2028 ist es nein. -/
example : unterstuetzungFrist ⟨2027, 1, 4⟩ ⟨2028, 1, 5⟩ = .nein := by decide

/-- Einladung ohne Hinweis: offen, auch wenn die Person nicht erscheint. Mit Hinweis und Nichterscheinen endet die Pflicht. -/
example : weiterbehandlungPflicht false .nein = .offen := by decide
example : weiterbehandlungPflicht true .nein = .nein := by decide

/-- Beispiel Landesangelegenheit: Art. II führt auf das Land. -/
example : zustaendigeStelle .ja = .land := by decide

end AustrianLawLean.WrPetitionen.Voraussetzungen
