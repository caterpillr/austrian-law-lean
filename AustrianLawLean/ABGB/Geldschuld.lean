import AustrianLawLean.Grundlagen.Wertung

/-!
# Geldschulden: Erfüllungsort, Überweisung, Fremdwährung (§§ 907a, 907b ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 907a (`NOR40148659`), § 907b (`NOR40148656`).

Zitate:
* **§ 907a ABGB:** „(1) Eine Geldschuld ist am Wohnsitz oder an der Niederlassung des Gläubigers zu erfüllen, indem der Geldbetrag dort übergeben oder auf ein vom Gläubiger bekanntgegebenes Bankkonto überwiesen wird. Haben sich nach der Entstehung der Forderung der Wohnsitz oder die Niederlassung des Gläubigers oder dessen Bankverbindung geändert, so trägt der Gläubiger eine dadurch bewirkte Erhöhung der Gefahr und der Kosten für die Erfüllung. (2) Wird eine Geldschuld durch Banküberweisung erfüllt, so hat der Schuldner den Überweisungsauftrag so rechtzeitig zu erteilen, dass der geschuldete Betrag bei Fälligkeit auf dem Konto des Gläubigers wertgestellt ist. Wenn der Fälligkeitstermin nicht schon im Vorhinein bestimmt ist, sondern die Fälligkeit erst durch Erbringung der Gegenleistung, Rechnungsstellung, Zahlungsaufforderung oder einen gleichartigen Umstand ausgelöst wird, hat der Schuldner den Überweisungsauftrag ohne unnötigen Aufschub nach Eintritt des für die Fälligkeit maßgeblichen Umstands zu erteilen. Der Schuldner trägt die Gefahr für die Verzögerung oder das Unterbleiben der Gutschrift auf dem Konto des Gläubigers, soweit die Ursache dafür nicht beim Bankinstitut des Gläubigers liegt.“
* **§ 907b ABGB:** „(1) Ist eine in ausländischer Währung ausgedrückte Geldschuld im Inland zu zahlen, so kann die Zahlung in inländischer Währung erfolgen, es sei denn, dass die Zahlung in ausländischer Währung ausdrücklich bedungen worden ist. (2) Die Umrechnung erfolgt nach dem zur Zeit der Zahlung am Zahlungsort maßgeblichen Kurswert. Wenn der Schuldner die Zahlung verzögert, hat der Gläubiger die Wahl zwischen dem bei Fälligkeit und dem zur Zeit der Zahlung maßgeblichen Kurswert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §907a"` (3 Treffer, alle gelesen), `"ABGB §907b"` (2 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 907a, OGH RS0130821** (`ECLI:AT:OGH0002:2016:RS0130821`, 1 Entscheidung, 2016): »Nach § 907a Abs 1 ABGB idF ZVG BGBl I 2013/50, ist eine Geldschuld am Wohnsitz oder an der Niederlassung des Gläubigers zu erfüllen. Geldschulden sind somit Bringschulden.« Das Modell führt es als `geldschuldOrt`.
* **§ 907a, OGH RS0131048** (`ECLI:AT:OGH0002:2016:RS0131048`, 1 Entscheidung, 2016): Das in den Materialien genannte Beispiel (Verlegung der Bankverbindung zu einem Bankinstitut auf die Cayman Islands) treffe keine Aussage darüber, ob § 907a Abs 1 Satz 2 auch Fälle einer Verzögerungsgefahr bei Bekanntgabe einer verkehrsüblichen neuen Bankverbindung umfasst; eine maßgebliche Gefahrenerhöhung könne etwa vorliegen, wenn dem Schuldner die Änderung knapp vor dem Fälligkeitstag mitgeteilt wurde. Das Modell rechnet die Erhöhung als Eingabe; was eine Erhöhung der Gefahr ist, bleibt Wertung.
* **§ 907a, LG Korneuburg RKO0000030** (`ECLI:AT:LG00119:2021:RKO0000030`, 22 R 171/21h, 2021; Gericht erster oder zweiter Instanz, kein Höchstgericht): Der Umstand, dass der Fluggast den Flugpreis im Voraus mittels Kreditkarte gezahlt hat, mache diese Kreditkarte nicht zu einem »vom Gläubiger bekannt gegebenen Bankkonto« im Sinn des § 907a ABGB, sodass eine ohne gesonderte (allenfalls schlüssige) Vereinbarung auf die Kreditkarte vorgenommene Zahlung nicht schuldbefreiend sei. Das Modell führt es über die Eingabe `kontoBekanntgegeben`.
* **§ 907b, OGH RS0061064** (`ECLI:AT:OGH0002:1990:RS0061064`, 7 Entscheidungen, zuletzt 2021): »Eine geschuldete Fremdwährung ist weder für den Schuldner noch für den Gläubiger durch eine andere Fremdwährung substituierbar. Eine Befugnis, in irgendeiner Währung seiner Wahl zu bezahlen, besteht daher nicht.« Das Modell führt es als `zahlungErlaubt`.
* **§ 907b, OGH RS0133278** (`ECLI:AT:OGH0002:2020:RS0133278`, 1 Entscheidung, 2020): Die Referenzkurse der EZB seien unverbindliche Richtkurse; ob der von der Bank ermittelte Briefkurs objektiv richtig ist, könne nur im Einzelfall durch Sachverständige geklärt werden. Nicht modelliert; der Kurswert ist Eingabe.
* Der Rechtssatz **RS0107960** zu § 905 Abs 2 nennt eine Gefahrtragungsregel für Geldzahlungen; siehe `ABGB.ErfuellungZeitOrt` (Hinweis zur Zählung).

## Spannungen

* § 907a Abs 1 Satz 1: „am Wohnsitz oder an der Niederlassung des Gläubigers“. Der Wortlaut sagt nicht, welcher Ort gilt, wenn der Gläubiger beide hat; RS0130821 nennt bei einer Niederlassung in Österreich die Niederlassung als Ort. Das Modell lässt den Fall offen (`Zahlort.beideMoeglich`).
* § 907a Abs 2 Satz 3: „soweit“ die Ursache nicht beim Bankinstitut des Gläubigers liegt; der Wortlaut lässt eine Teilung bei mehreren Ursachen zu, sagt aber nicht, nach welchem Maß. Das Modell führt `Ursache`: ganz, teilweise, nicht beim Bankinstitut; bei „teilweise“ nennt es nur `geteilt`.
* § 907a Abs 2 Satz 1: „bei Fälligkeit … wertgestellt“; ob die Wertstellung am Fälligkeitstag selbst noch rechtzeitig ist, sagt der Wortlaut nicht; das Modell nimmt es an (`rechtzeitig_gdw`, Grenze beidseitig in `rechtzeitig_beispiele`).
* § 907b Abs 2: Rundung und Kursquelle nennt der Wortlaut nicht; das Modell rechnet ganzzahlig abgerundet (`umrechnen`, Annahme 3).

## Befunde

* **§ 907a Abs 1: Hat der Gläubiger nur einen Wohnsitz, gilt er, hat er nur eine Niederlassung, gilt sie; hat er beide, bleibt es offen (`geldschuldOrt`, `ort_beispiele`). Die Erfüllung geschieht durch Übergabe dort oder durch Überweisung auf ein bekanntgegebenes Konto; eine Überweisung auf ein nicht bekanntgegebenes Konto genügt nicht (`ueberweisung_unbekanntes_konto_genuegt_nicht`, `uebergabe_genuegt`). Eine Änderung nach Entstehung der Forderung geht in Höhe der Erhöhung zu Lasten des Gläubigers, nie in Höhe einer Ersparnis (`erhoehung_gdw`, `erhoehung_traeger`).**
* **§ 907a Abs 2: Rechtzeitig ist die Überweisung bei bestimmter Fälligkeit genau dann, wenn die Wertstellung spätestens am Fälligkeitstag liegt (`rechtzeitig_gdw`); bei erst später ausgelöster Fälligkeit hängt es an der Wertung „ohne unnötigen Aufschub“ (`unbestimmt_haengt_an_wertung`). Der Schuldner trägt die Gefahr der Verzögerung, soweit die Ursache nicht beim Bankinstitut des Gläubigers liegt (`gefahr_schuldner`, `gefahr_glaeubiger`, `gefahr_geteilt`).**
* **§ 907b Abs 1: Eine Fremdwährungsschuld darf im Inland in inländischer Währung gezahlt werden, außer es ist ausdrücklich Zahlung in der Fremdwährung bedungen (`inland_zulaessig`, `ausdruecklich_nur_fremdwaehrung`); nach der Rechtsprechung ist die geschuldete Fremdwährung nicht durch eine andere Fremdwährung ersetzbar (`andere_fremdwaehrung_nicht`).**
* **§ 907b Abs 2: Umgerechnet wird nach dem Kurs zur Zeit der Zahlung; bei Verzögerung wählt der Gläubiger zwischen dem Kurs bei Fälligkeit und dem bei Zahlung, ohne Verzögerung gibt es die Wahl nicht (`ohne_verzoegerung_kurs_zahlung`, `verzoegert_wahl_hoechstens_max`, `kurswahl_beispiele`).**

**Annahmen:** (1) Ob der Gläubiger einen Wohnsitz oder eine Niederlassung hat, ob das Konto bekanntgegeben wurde, ob die Fälligkeit im Vorhinein bestimmt ist, die Tage von Fälligkeit und Wertstellung, die Kosten, die Währungen und der Kurswert sind Tatsachen und Eingaben. (2) „Ohne unnötigen Aufschub“ ist eine Wertung (`ja`, `nein`, `offen`). (3) Beträge in ganzen Cent; der Kurs ist ein Bruch aus Zähler und Nenner, das Ergebnis wird abgerundet (der Wortlaut sagt dazu nichts). (4) Die Währungen sind Kennzahlen. (5) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 907a: Was „bekanntgegeben“ heißt (RKO0000030 zur Kreditkarte), die Gefahrenerhöhung im Einzelnen (RS0131048), die Wirkung der Gutschrift (Schuldbefreiung), Gerichtsstand am Ort der Niederlassung (RS0130821; Brüssel-I-Verordnung).
* § 907b: Die Ermittlung des Kurswertes (RS0133278), Zahlungsort, Währungsrecht der Urteilsfassung (RS0017608, siehe `ABGB.ErfuellungZeitOrt`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 907a, 907b ABGB, OGH RS0061064, RS0130821, RS0131048 | `rechtzeitig_gdw`, `erhoehung_gdw`, `inland_zulaessig`, `verzoegert_wahl_hoechstens_max`

namespace AustrianLawLean.ABGB.Geldschuld

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Erfüllungsort der Geldschuld (§ 907a Abs 1 ABGB) -/

/-- Der Ort, an dem eine Geldschuld zu erfüllen ist. -/
inductive Zahlort where
  /-- Der Wohnsitz des Gläubigers. -/
  | wohnsitz
  /-- Die Niederlassung des Gläubigers. -/
  | niederlassung
  /-- Der Gläubiger hat Wohnsitz und Niederlassung; der Wortlaut sagt nicht, welcher gilt. -/
  | beideMoeglich
  /-- Der Gläubiger hat weder: § 907a Abs 1 benennt keinen Ort. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 907a Abs 1 Satz 1: „am Wohnsitz oder an der Niederlassung des Gläubigers“. -/
def geldschuldOrt (hatWohnsitz hatNiederlassung : Bool) : Zahlort :=
  match hatWohnsitz, hatNiederlassung with
  | true, false => .wohnsitz
  | false, true => .niederlassung
  | true, true => .beideMoeglich
  | false, false => .keiner

/-- Beispiele (alle Ausgänge). -/
theorem ort_beispiele :
    geldschuldOrt true false = .wohnsitz ∧ geldschuldOrt false true = .niederlassung ∧
    geldschuldOrt true true = .beideMoeglich ∧ geldschuldOrt false false = .keiner := by
  decide

/-- § 907a Abs 1 Satz 1: Die Erfüllung geschieht durch Übergabe des Geldbetrages am Ort oder durch Überweisung auf ein vom Gläubiger bekanntgegebenes Bankkonto. -/
def zahlungswegGenuegt (uebergabeAmOrt ueberweisung kontoBekanntgegeben : Bool) : Bool :=
  uebergabeAmOrt || (ueberweisung && kontoBekanntgegeben)

/-- **Befund (§ 907a Abs 1):** Eine Überweisung auf ein vom Gläubiger nicht bekanntgegebenes Konto genügt nicht (ohne Übergabe). -/
theorem ueberweisung_unbekanntes_konto_genuegt_nicht : zahlungswegGenuegt false true false = false := by
  decide

/-- **Befund (§ 907a Abs 1):** Die Übergabe am Ort genügt, gleich wie Überweisung und Konto stehen; die Überweisung genügt auf das bekanntgegebene Konto. -/
theorem uebergabe_genuegt (u k : Bool) : zahlungswegGenuegt true u k = true ∧ zahlungswegGenuegt false true true = true := by
  simp [zahlungswegGenuegt]

/-- § 907a Abs 1 Satz 2: Die Erhöhung der Kosten (oder der Gefahr, in Geld bewertet) für die Erfüllung nach Änderung von Wohnsitz, Niederlassung oder Bankverbindung des Gläubigers,
    in Cent; eine Ersparnis ist keine Erhöhung. -/
def erhoehung (kostenVorherCent kostenNachherCent : Nat) : Nat :=
  kostenNachherCent - kostenVorherCent

/-- **Befund (§ 907a Abs 1 Satz 2):** Der Gläubiger trägt eine Erhöhung genau in ihrer Höhe. -/
theorem erhoehung_gdw (v n : Nat) (h : v ≤ n) : erhoehung v n + v = n := by
  simp only [erhoehung]
  omega

/-- **Befund (§ 907a Abs 1 Satz 2):** Eine Ersparnis oder gleich hohe Kosten sind keine Erhöhung. -/
theorem erhoehung_traeger (v n : Nat) (h : n ≤ v) : erhoehung v n = 0 := by
  simp only [erhoehung]
  omega

/-! ## Überweisung (§ 907a Abs 2 ABGB) -/

/-- Ob der Überweisungsauftrag rechtzeitig erteilt wurde. -/
inductive Rechtzeitigkeit where
  | rechtzeitig
  | verspaetet
  /-- Es hängt an der offenen Wertung „ohne unnötigen Aufschub“. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Lage der Überweisung. Keine Voreinstellungen. -/
structure Ueberweisung where
  /-- Der Fälligkeitstermin ist im Vorhinein bestimmt. -/
  faelligkeitImVorhinein : Bool
  /-- Der Tag der Fälligkeit (nur bei im Vorhinein bestimmter Fälligkeit maßgeblich). -/
  faelligkeitTag : Nat
  /-- Der Tag, an dem der Betrag auf dem Konto des Gläubigers wertgestellt ist. -/
  wertstellungTag : Nat
  /-- Der Schuldner hat den Überweisungsauftrag ohne unnötigen Aufschub nach Eintritt des für die Fälligkeit maßgeblichen Umstands erteilt (Wertung). -/
  auftragOhneUnnoetigenAufschub : Wertung
  deriving DecidableEq, Repr

/-- § 907a Abs 2 Satz 1 und 2: Bei im Vorhinein bestimmter Fälligkeit muss der Betrag bei Fälligkeit wertgestellt sein (Annahme: am Fälligkeitstag genügt); sonst muss der
    Auftrag ohne unnötigen Aufschub erteilt werden. -/
def Ueberweisung.rechtzeitig (u : Ueberweisung) : Rechtzeitigkeit :=
  if u.faelligkeitImVorhinein then
    (if u.wertstellungTag ≤ u.faelligkeitTag then .rechtzeitig else .verspaetet)
  else match u.auftragOhneUnnoetigenAufschub with
    | .ja => .rechtzeitig
    | .nein => .verspaetet
    | .offen => .offen

/-- **Befund (§ 907a Abs 2 Satz 1):** Bei im Vorhinein bestimmter Fälligkeit ist die Überweisung rechtzeitig genau dann, wenn die Wertstellung spätestens am Fälligkeitstag liegt. -/
theorem rechtzeitig_gdw (f s : Nat) (w : Wertung) :
    (Ueberweisung.mk true f s w).rechtzeitig = .rechtzeitig ↔ s ≤ f := by
  by_cases h : s ≤ f <;> simp [Ueberweisung.rechtzeitig, h]

/-- **Befund (§ 907a Abs 2 Satz 2):** Bei erst später ausgelöster Fälligkeit hängt die Rechtzeitigkeit allein an der Wertung, gleich wie die Tage stehen. -/
theorem unbestimmt_haengt_an_wertung (f s : Nat) :
    (Ueberweisung.mk false f s .ja).rechtzeitig = .rechtzeitig ∧ (Ueberweisung.mk false f s .nein).rechtzeitig = .verspaetet ∧
    (Ueberweisung.mk false f s .offen).rechtzeitig = .offen := by
  simp [Ueberweisung.rechtzeitig]

/-- Beispiele (Grenzen beidseitig): Fälligkeit am Tag 10: Wertstellung an Tag 10 rechtzeitig, an Tag 11 verspätet. -/
theorem rechtzeitig_beispiele :
    (Ueberweisung.mk true 10 10 .offen).rechtzeitig = .rechtzeitig ∧ (Ueberweisung.mk true 10 11 .offen).rechtzeitig = .verspaetet ∧
    (Ueberweisung.mk true 10 9 .offen).rechtzeitig = .rechtzeitig := by
  decide

/-- Ursache der Verzögerung oder des Unterbleibens der Gutschrift. -/
inductive Ursache where
  /-- Die Ursache liegt ganz beim Bankinstitut des Gläubigers. -/
  | ganzBeiBankDesGlaeubigers
  /-- Die Ursache liegt teilweise dort. -/
  | teilweiseBeiBankDesGlaeubigers
  /-- Die Ursache liegt nicht dort. -/
  | nichtBeiBankDesGlaeubigers
  deriving DecidableEq, Repr

/-- Wer die Gefahr trägt. -/
inductive Gefahrtraeger where
  | schuldner
  | glaeubiger
  /-- Teilweise Ursache beim Bankinstitut des Gläubigers: „soweit“; das Maß nennt der Wortlaut nicht. -/
  | geteilt
  deriving DecidableEq, Repr

/-- § 907a Abs 2 Satz 3: Der Schuldner trägt die Gefahr, soweit die Ursache nicht beim Bankinstitut des Gläubigers liegt. -/
def gefahrtraeger (u : Ursache) : Gefahrtraeger :=
  match u with
  | .ganzBeiBankDesGlaeubigers => .glaeubiger
  | .teilweiseBeiBankDesGlaeubigers => .geteilt
  | .nichtBeiBankDesGlaeubigers => .schuldner

/-- **Befund (§ 907a Abs 2 Satz 3):** Liegt die Ursache nicht beim Bankinstitut des Gläubigers, trägt der Schuldner die Gefahr. -/
theorem gefahr_schuldner : gefahrtraeger .nichtBeiBankDesGlaeubigers = .schuldner := by
  decide

/-- **Befund (§ 907a Abs 2 Satz 3):** Liegt die Ursache ganz dort, trägt der Gläubiger die Gefahr. -/
theorem gefahr_glaeubiger : gefahrtraeger .ganzBeiBankDesGlaeubigers = .glaeubiger := by
  decide

/-- **Befund (§ 907a Abs 2 Satz 3):** Liegt die Ursache teilweise dort, ist die Gefahr geteilt; das Maß steht nicht im Wortlaut. -/
theorem gefahr_geteilt : gefahrtraeger .teilweiseBeiBankDesGlaeubigers = .geteilt := by
  decide

/-! ## Fremdwährung (§ 907b ABGB) -/

/-- § 907b Abs 1 und RS0061064: Darf die Zahlung in der Währung `angeboten` erfolgen, wenn `geschuldet` geschuldet wird? `inland`: Kennzahl der inländischen Währung. Die
    geschuldete Währung selbst geht immer; die inländische nur, wenn die Zahlung im Inland zu erfolgen hat und die Zahlung in der geschuldeten Fremdwährung nicht
    ausdrücklich bedungen ist; jede andere Währung nie. -/
def zahlungErlaubt (inland geschuldet angeboten : Nat) (imInlandZuZahlen ausdruecklichBedungen : Bool) : Bool :=
  decide (angeboten = geschuldet) ||
    (imInlandZuZahlen && !ausdruecklichBedungen && decide (geschuldet ≠ inland) && decide (angeboten = inland))

/-- **Befund (§ 907b Abs 1):** Im Inland darf eine Fremdwährungsschuld in inländischer Währung gezahlt werden, wenn die Fremdwährung nicht ausdrücklich bedungen ist. -/
theorem inland_zulaessig (i g : Nat) (h : g ≠ i) : zahlungErlaubt i g i true false = true := by
  simp [zahlungErlaubt, h]

/-- **Befund (§ 907b Abs 1):** Ist die Zahlung in ausländischer Währung ausdrücklich bedungen, ist die inländische ausgeschlossen. -/
theorem ausdruecklich_nur_fremdwaehrung (i g : Nat) (h : g ≠ i) : zahlungErlaubt i g i true true = false := by
  simp [zahlungErlaubt, h, Ne.symm h]

/-- **Rechtsprechungssatz (RS0061064):** Eine andere Fremdwährung als die geschuldete (und nicht die inländische) ist nie zulässig. -/
theorem andere_fremdwaehrung_nicht (i g a : Nat) (b1 b2 : Bool) (h1 : a ≠ g) (h2 : a ≠ i) : zahlungErlaubt i g a b1 b2 = false := by
  simp [zahlungErlaubt, h1, h2]

/-- Welchen Kurswert der Gläubiger wählt. -/
inductive Kurswahl where
  /-- Der bei Fälligkeit maßgebliche Kurswert. -/
  | beiFaelligkeit
  /-- Der zur Zeit der Zahlung maßgebliche Kurswert. -/
  | beiZahlung
  deriving DecidableEq, Repr

/-- Ein Kurs als Bruch: Cent der inländischen Währung je Einheit der kleinsten Fremdwährungseinheit, als `zaehler / nenner` (Annahme 3). -/
structure Kurs where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- Umrechnung eines Fremdwährungsbetrags (kleinste Einheit) in Cent, abgerundet. -/
def umrechnen (betrag : Nat) (k : Kurs) : Nat :=
  betrag * k.zaehler / k.nenner

/-- § 907b Abs 2: Der zu zahlende Betrag in Cent. Ohne Verzögerung gilt der Kurs zur Zeit der Zahlung; bei Verzögerung wählt der Gläubiger. -/
def zuZahlenCent (betrag : Nat) (verzoegert : Bool) (wahl : Kurswahl) (kursFaelligkeit kursZahlung : Kurs) : Nat :=
  if !verzoegert then umrechnen betrag kursZahlung
  else match wahl with
    | .beiFaelligkeit => umrechnen betrag kursFaelligkeit
    | .beiZahlung => umrechnen betrag kursZahlung

/-- **Befund (§ 907b Abs 2 Satz 1):** Ohne Verzögerung gilt der Kurs zur Zeit der Zahlung, gleich wie der Gläubiger „wählt“. -/
theorem ohne_verzoegerung_kurs_zahlung (b : Nat) (w : Kurswahl) (kf kz : Kurs) :
    zuZahlenCent b false w kf kz = umrechnen b kz := by
  simp [zuZahlenCent]

/-- **Befund (§ 907b Abs 2 Satz 2):** Bei Verzögerung ist jede Wahl höchstens so viel wie die günstigere für den Gläubiger, und die günstigere ist wählbar. -/
theorem verzoegert_wahl_hoechstens_max (b : Nat) (w : Kurswahl) (kf kz : Kurs) :
    zuZahlenCent b true w kf kz ≤ max (umrechnen b kf) (umrechnen b kz) ∧
    (zuZahlenCent b true .beiFaelligkeit kf kz = max (umrechnen b kf) (umrechnen b kz) ∨
     zuZahlenCent b true .beiZahlung kf kz = max (umrechnen b kf) (umrechnen b kz)) := by
  constructor
  · cases w <;> simp [zuZahlenCent] <;> omega
  · simp only [zuZahlenCent]
    by_cases h : umrechnen b kf ≤ umrechnen b kz
    · right; simp [Nat.max_eq_right h]
    · left; simp [Nat.max_eq_left (by omega : umrechnen b kz ≤ umrechnen b kf)]

/-- Beispiele: 1 000 Einheiten (100 000 kleinste Einheiten) der Fremdwährung; Kurs bei Fälligkeit 9/10, bei Zahlung 11/10. Ohne Verzögerung: Kurs der Zahlung (110 000 Cent).
    Bei Verzögerung: Wahl der Fälligkeit 90 000 Cent, Wahl der Zahlung 110 000 Cent. -/
theorem kurswahl_beispiele :
    zuZahlenCent 100000 false .beiFaelligkeit ⟨9, 10⟩ ⟨11, 10⟩ = 110000 ∧
    zuZahlenCent 100000 true .beiFaelligkeit ⟨9, 10⟩ ⟨11, 10⟩ = 90000 ∧
    zuZahlenCent 100000 true .beiZahlung ⟨9, 10⟩ ⟨11, 10⟩ = 110000 := by
  decide

end AustrianLawLean.ABGB.Geldschuld
