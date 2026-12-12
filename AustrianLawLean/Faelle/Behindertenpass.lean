import AustrianLawLean.BBG.Einschaetzung
import AustrianLawLean.BBG.Behindertenpass
import AustrianLawLean.BBG.Zusatzeintragungen
import AustrianLawLean.BBG.Verfahren
import AustrianLawLean.VersStG.Gegenstand

/-!
# Fall: Knieprothese, Herz und der Parkausweis (fiktiver Fall)

## Sachverhalt

Renate Auer, 58, wohnt in Freistadt und arbeitet als Buchhalterin. Sie hat seit einem Unfall eine Knieprothese und eine
Herzerkrankung. Pflegegeld, eine Pension, erhöhte Familienbeihilfe oder einen Bescheid über ihren Grad der Behinderung hat sie
nicht. Am Montag, 2. März 2026 beantragt sie beim Sozialministeriumservice einen Behindertenpass und die Zusatzeintragung
„Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel“. Zur Untersuchung fährt sie 64 Straßenkilometer.

Das Gutachten schätzt das Knie mit 40 vH und das Herz mit 30 vH ein. Der Sachverständige hält fest, dass sich die Herzerkrankung
auf die Belastbarkeit des Knies besonders nachteilig auswirkt, und erhöht den Gesamtgrad um 10 auf 50 vH; eine Änderung erwartet
er nicht. Die Gehstrecke hält er für nicht erheblich eingeschränkt. Das Sozialministeriumservice stellt den Pass aus und weist
den Antrag auf die Zusatzeintragung mit Bescheid ab, zugestellt am Freitag, 4. Dezember 2026.

Frau Auer erhebt am Dienstag, 12. Jänner 2027 Beschwerde und legt einen neuen Befund ihres Orthopäden vor. In der
Beschwerdevorentscheidung kommt ein neues Gutachten zum Ergebnis, dass die Funktionen der unteren Extremitäten dauerhaft erheblich
eingeschränkt sind. Sie bekommt die Eintragung und einen Parkausweis und möchte ihr Auto, das nur auf sie zugelassen ist, von der
motorbezogenen Versicherungssteuer befreien lassen.

Was wäre gewesen, wenn sie die Abweisung hingenommen und am 1. März 2027 einen neuen Antrag gestellt hätte, weil das Knie ein
zweites Mal operiert wurde?

## Was der Fall zeigt

* **Zwei Werte, ein Gesamtgrad.** 40 und 30 vH ergeben nicht 70, sondern den höchsten Wert und die Erhöhung, die das Gutachten
  feststellt: 50 vH (`auer_grad`); die Werte 40 und 30 vH und die Erhöhung um 10 sind festgestellte Zehnersätze (§ 2 Abs 3 der
  Einschätzungsverordnung). Ohne diese Wertung wäre offen, ob 50 vH erreicht sind.
* **Der Pass hängt an Abs 2 (Lesart).** Frau Auer hat keine der Grundlagen des § 40 Abs 1 Z 1 bis 5; einen Pass bekommt sie im
  Modell nur, wenn eine Ermächtigung nach § 40 Abs 2 ihren Fall deckt. Der Fall **nimmt das an**; ohne diese Annahme ist das
  Ergebnis offen (`auer_pass`). Dass die Einschätzung ihres Grades im selben Passverfahren nicht selbst als Z 1 zählt, ist eine
  **Lesart**: Sie stützt sich auf § 41 Abs 1 Z 3 BBG, wonach das Bundesamt den Grad einschätzt, „wenn […] 3. ein Fall des § 40
  Abs. 2 vorliegt“, solche Personen also als Fälle des Abs 2 behandelt. Ein früherer Bescheid über den Grad würde nach Z 1 zählen;
  Frau Auer hat keinen. Weil keine Änderung zu erwarten ist, ist der Pass unbefristet.
* **Beschwerde mit neuem Befund.** Die sechs Wochen des § 46 BBG enden am 15. Jänner 2027, die Beschwerde am 12. Jänner ist
  rechtzeitig; nach der allgemeinen Frist von vier Wochen wäre sie verspätet gewesen (Ende 4. Jänner 2027). Den neuen Befund
  darf sie vorlegen, weil die Beschwerde noch nicht dem Bundesverwaltungsgericht vorgelegt ist (VwGH Ra 2023/11/0140). Die Frist für
  die Beschwerdevorentscheidung (zwölf Wochen, Lesart: ab Einlangen) endet am 6. April 2027 (`auer_beschwerde`).
* **Von der Eintragung zum Parkausweis und zur Steuerbefreiung.** Mit der dauerhaften, erheblichen Einschränkung der unteren
  Extremitäten ist die Benützung öffentlicher Verkehrsmittel unzumutbar (§ 1 Abs 4 Z 3 der Verordnung). Auf das zweite Gutachten
  hin entscheidet die Behörde die Wertung; der Fall nimmt an, dass sie die Eintragung vornimmt. Mit der Eintragung im gültigen Pass
  ist der Parkausweis nach § 3 Abs 1 der Verordnung auszustellen, und die Eintragung erfüllt § 4 Abs 3 Z 9 lit b VersStG
  (`auer_parkausweis`). Die übrigen Voraussetzungen der Befreiung (Zulassung, Verwendung, ein Fahrzeug, Ansuchen) nimmt der Fall an.
* **Ein neuer Antrag binnen eines Jahres.** Ein Antrag am 1. März 2027 wäre zurückzuweisen gewesen, **wenn** die zweite Operation eine
  Änderung ist, die erst ein Gutachten feststellen kann, also nicht offenkundig (VwGH 2008/11/0083); der Fall **nimmt das an**
  (`pruefungNoetig = .ja`), die Wertung steht nicht im Gesetz. Wann die Sperre endet, hängt an
  einer **Lesart**: Rechnet man das Jahr ab der Zustellung des Bescheids (4. Dezember 2026), ist ein Antrag ab 5. Dezember 2027
  inhaltlich zu prüfen; rechnet man ab dem Tag, an dem die Beschwerdefrist abläuft (15. Jänner 2027; die Rechtskraft tritt mit dem
  Ende dieses Tages ein), erst ab 16. Jänner 2028. Der Antrag vom 1. März 2027 ist nach beiden Rechnungen gesperrt
  (`auer_sperrfrist`).
* **Reisekosten:** 64 km einfache Strecke übersteigen 50 km, der Ausschluss des § 45 Abs 6 Satz 2 BBG greift also nicht
  (`auer_reisekosten`). Ladung des Sozialministeriumservice (der Fall nimmt sie an) und Umfang nach § 49 KOVG 1957 sind nicht
  modelliert.

## Verwendete Normen

§§ 40, 42, 43, 45, 46 BBG (`BBG/Behindertenpass.lean`, `BBG/Verfahren.lean`), §§ 2, 3 Einschätzungsverordnung
(`BBG/Einschaetzung.lean`), § 1 Abs 4 Z 3 und § 3 der Verordnung BGBl. II Nr. 495/2013 und § 43 Abs 1a BBG
(`BBG/Zusatzeintragungen.lean`), § 7 Abs 4 VwGVG (`VwGVG/Beschwerde.lean`), §§ 32, 33 AVG (`AVG/Fristen.lean`), § 4 Abs 3 Z 9
VersStG (`VersStG/Gegenstand.lean`); VwGH 2008/11/0083, Ra 2023/11/0140, Ra 2017/11/0008; VfGH G225/2021.

## Nicht modelliert

* Die Positionen der Anlage zur Einschätzungsverordnung für Knie und Herz (die Werte 40 und 30 vH sind erfunden), § 29b StVO
  (was der Parkausweis erlaubt), der Inhalt der Vereinbarungen nach § 40 Abs 2 BBG, die übrigen Voraussetzungen der
  Versicherungssteuerbefreiung und der Umfang des Reisekostenersatzes (§ 49 KOVG 1957).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Behindertenpass

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (kalender2026 tagNr)

open BBG.Einschaetzung in
/-- Zwei Werte, ein Gesamtgrad: 40 und 30 vH mit einer Erhöhung um 10 ergeben 50 vH; die Wertung „erhöht auf 50“ ergibt ja, ohne
    sie offen. -/
theorem auer_grad :
    gesamtgrad [40, 30] 10 = 50 ∧ summe [40, 30] = 70 ∧
    mindestensFuenfzig [40, 30] .ja = .ja ∧ mindestensFuenfzig [40, 30] .offen = .offen := by
  decide

open BBG.Einschaetzung BBG.Behindertenpass in
/-- Der Pass nach § 40 Abs 2 (Annahme: eine Ermächtigung deckt den Fall), ohne Annahme offen, nie nach Abs 1; der Grad ist der
    Gesamtgrad aus `auer_grad` (`gesamtgrad [40, 30] 10`); unbefristet, weil keine Änderung zu erwarten ist. -/
theorem auer_pass :
    gesamtgrad [40, 30] 10 = 50 ∧
    pruefe { inland := true, grad := gesamtgrad [40, 30] 10, grundlagen := [], ermaechtigtAbs2 := .ja } = .ausstellenAbs2 ∧
    pruefe { inland := true, grad := gesamtgrad [40, 30] 10, grundlagen := [], ermaechtigtAbs2 := .offen } = .offen ∧
    befristung .nein = .unbefristet := by
  decide

open BBG.Verfahren in
/-- Beschwerde am 12. Jänner 2027: rechtzeitig nach § 46 BBG (Ende 15. Jänner 2027), nach § 7 Abs 4 VwGVG wäre sie verspätet
    (Ende 4. Jänner 2027); der neue Befund ist vor der Vorlage zulässig; die Frist für die Beschwerdevorentscheidung endet am
    6. April 2027. -/
theorem auer_beschwerde :
    beschwerdefristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 15 ∧
    tagNr 2027 1 12 ≤ beschwerdefristEnde kalender2026 (tagNr 2026 12 4) ∧
    ¬ tagNr 2027 1 12 ≤ VwGVG.Beschwerde.beschwerdefristEnde kalender2026 .bescheid (tagNr 2026 12 4) ∧
    neuerungenZulaessig .beschwerdeVorVorlage = true ∧
    bveFristEnde kalender2026 (tagNr 2027 1 12) = tagNr 2027 4 6 := by
  decide

open BBG.Zusatzeintragungen in
/-- Erstes Gutachten: keine erhebliche Einschränkung, kein anderer Grund: nicht unzumutbar (Abweisung). Zweites Gutachten:
    erheblich eingeschränkt: unzumutbar. Der Fall nimmt an, dass die Behörde daraufhin die Eintragung vornimmt (`eintragungZ3 := true`
    in `parkausweis`, das ist die Tatsache der Eintragung im Pass, nicht die Wertung); mit ihr ist der Parkausweis auszustellen. Die
    Eintragung erfüllt lit b der Befreiung von der motorbezogenen Versicherungssteuer (übrige Voraussetzungen angenommen). -/
theorem auer_parkausweis :
    unzumutbar { alterMonate := 58 * 12, dauerhaft := .ja, sehenTaubblind := false,
                 erheblicheEinschraenkung := .nein, andererGrund := .nein } = .nein ∧
    unzumutbar { alterMonate := 58 * 12, dauerhaft := .ja, sehenTaubblind := false,
                 erheblicheEinschraenkung := .ja, andererGrund := .nein } = .ja ∧
    parkausweis true true = true ∧
    ({ ausschliesslichZugelassen := true, eintragungBehindertenpass := true, vorwiegendPersoenlich := true,
       nurEinFahrzeug := true, ansuchenGestellt := true } : VersStG.Gegenstand.Behinderung).ausgenommen = true := by
  decide

open BBG.Verfahren in
/-- Neuer Antrag am 1. März 2027 nach Abweisung: Annahme des Falls: Die zweite Operation braucht ein Gutachten, ist also nicht offenkundig:
    zurückzuweisen, ob das Jahr ab der Zustellung (4. Dezember 2026) oder ab dem Tag des Ablaufs der Beschwerdefrist (15. Jänner 2027;
    die Rechtskraft tritt mit dem Ende dieses Tages ein) gerechnet wird. Ab der Zustellung gerechnet am 4. Dezember 2027 noch
    gesperrt, am 5. Dezember 2027 nicht mehr; ab dem 15. Jänner 2027 gerechnet am 15. Jänner 2028 noch gesperrt, am 16. Jänner 2028
    nicht mehr (Lesarten). -/
theorem auer_sperrfrist :
    pruefeAntrag .zusatzeintragung (some ⟨2026, 12, 4⟩) ⟨2027, 3, 1⟩ .ja .ja = .zurueckzuweisen ∧
    pruefeAntrag .zusatzeintragung (some ⟨2027, 1, 15⟩) ⟨2027, 3, 1⟩ .ja .ja = .zurueckzuweisen ∧
    pruefeAntrag .zusatzeintragung (some ⟨2026, 12, 4⟩) ⟨2027, 12, 4⟩ .ja .ja = .zurueckzuweisen ∧
    pruefeAntrag .zusatzeintragung (some ⟨2026, 12, 4⟩) ⟨2027, 12, 5⟩ .ja .ja = .inhaltlichZuPruefen ∧
    pruefeAntrag .zusatzeintragung (some ⟨2027, 1, 15⟩) ⟨2028, 1, 15⟩ .ja .ja = .zurueckzuweisen ∧
    pruefeAntrag .zusatzeintragung (some ⟨2027, 1, 15⟩) ⟨2028, 1, 16⟩ .ja .ja = .inhaltlichZuPruefen := by
  decide

open BBG.Verfahren in
/-- 64 km einfache Strecke: Der Ausschluss des § 45 Abs 6 Satz 2 BBG greift nicht (Ladung und Umfang nach § 49 KOVG 1957 nicht
    modelliert). -/
theorem auer_reisekosten : reisekostenersatz 64 = true := by decide

end AustrianLawLean.Faelle.Behindertenpass
