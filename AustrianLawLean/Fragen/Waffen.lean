import AustrianLawLean.WaffG.Kategorien
import AustrianLawLean.WaffG.Verlaesslichkeit
import AustrianLawLean.WaffG.Dokumente
import AustrianLawLean.WaffG.Anzahl
import AustrianLawLean.WaffG.AnzahlStufen
import AustrianLawLean.WaffG.Registrierung
import AustrianLawLean.WaffG.GewehreKategorieC

/-!
# Fragen: Waffenbesitzkarte und Waffenpass

Beispielfragen an die Module von AP 42. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Waffen

/-! ## Kategorien -/

open WaffG.Kategorien in
/-- **Frage:** Ich möchte eine halbautomatische Pistole (Zentralfeuer) kaufen, deren Magazin 17 Patronen
    fasst. Ist das eine Schusswaffe der Kategorie B, für die eine Waffenbesitzkarte genügt? Und wie
    ist es mit einem Magazin für 21 Patronen?
    **Antwort:** Ja, mit 17 Patronen ist sie Kategorie B (§ 19 Abs 1 WaffG); mit 21 Patronen ist sie
    verboten und gehört zu Kategorie A (§ 17 Abs 1 Z 7 WaffG), dafür gibt es nur eine Ausnahmebewilligung
    im Ermessen der Behörde. -/
theorem frage_pistole_magazin :
    kategorie { faustfeuerwaffe := true, halbautomatisch := true, zentralfeuer := true,
                magazin := 17 } = .b ∧
    kategorie { faustfeuerwaffe := true, halbautomatisch := true, zentralfeuer := true,
                magazin := 21 } = .a := by
  decide

/-! ## Verlässlichkeit -/

open WaffG.Verlaesslichkeit in
/-- **Frage:** Ich wurde wegen einer Rauferei zu drei Monaten Freiheitsstrafe verurteilt, die Strafe
    wurde bedingt nachgesehen und nicht widerrufen. Gelte ich damit schon kraft Gesetzes als nicht
    verlässlich im Sinn des Waffengesetzes?
    **Antwort:** Nein, bei bedingter Nachsicht einer Freiheitsstrafe von nicht mehr als sechs Monaten
    ohne Widerruf kann ein Mensch trotz nicht getilgter Verurteilung verlässlich sein (§ 8 Abs 4 WaffG);
    die Behörde prüft dann die Prognose nach § 8 Abs 1. Wäre die Strafe unbedingt gewesen, ja. -/
theorem frage_bedingte_nachsicht :
    abs3 [{ delikt := .gewalt, strafe := .freiheit ⟨3, 0⟩, nachsicht := .bedingt }] = false ∧
    abs3 [{ delikt := .gewalt, strafe := .freiheit ⟨3, 0⟩ }] = true := by
  decide

/-! ## Waffenbesitzkarte -/

open WaffG.Dokumente in
/-- **Frage:** Ich bin 22, EWR-Bürger, verlässlich und Inhaber einer Jagdkarte und brauche für die Jagd
    eine Repetierflinte. Habe ich Anspruch auf die Waffenbesitzkarte? Und ohne Jagdkarte?
    **Antwort:** Ja, mit gültiger Jagdkarte und Nachweis der Erforderlichkeit für die Jagd genügt das
    vollendete 21. Lebensjahr (§ 21 Abs 1a WaffG), und die Jagd ist eine Rechtfertigung (§ 22 Abs 1
    Z 3). Ohne Jagdkarte nein, dann wäre das Mindestalter 25 (§ 21 Abs 1).
    **Annahmen** (Wertungen, hier ausdrücklich entschieden): Es sprechen keine Tatsachen für einen verfassungsgefährdenden Angriff
    (§ 21 Abs 1 Satz 1), der Nachweis der jagdlichen Erforderlichkeit gilt als erbracht (§ 21 Abs 1a), und für den Beruf ist der
    Besitz nicht erforderlich (§ 21 Abs 1 Satz 2). Bliebe eine dieser Wertungen offen, wäre die Antwort `Entscheidung.offen`, wo es
    darauf ankommt (siehe `WaffG.Dokumente.ausstellung_offen_beispiele`). -/
theorem frage_jungjaeger_wbk :
    waffenbesitzkarte { alter := 22, ewr := true, jagdkarte := true, jagdErforderlich := .ja,
                        jagdOderSport := true, verfassungsgefaehrdung := .nein, berufErforderlich := .nein } = .anspruch ∧
    waffenbesitzkarte { alter := 22, ewr := true, jagdOderSport := true, verfassungsgefaehrdung := .nein,
                        berufErforderlich := .nein } = .versagt := by
  decide

open WaffG.Dokumente in
/-- **Frage:** Mit meiner Waffenbesitzkarte und gültigen Jagdkarte will ich die Repetierflinte auf dem
    Heimweg von der Jagd mit ins Wirtshaus nehmen. Darf ich sie dort führen?
    **Antwort:** Nein, die Waffenbesitzkarte berechtigt nur während der tatsächlichen Ausübung der Jagd
    zum Führen von Schusswaffen der Kategorie B (§ 20 Abs 2 WaffG); dafür bräuchten Sie einen
    Waffenpass. Ungeladen im geschlossenen Behältnis nur zum Transport führen Sie sie nicht (§ 7
    Abs 3). -/
theorem frage_wirtshaus :
    fuhrenKatBZulaessig false true true false = false ∧
    fuehrt { beiSich := true, geschlossenesBehaeltnis := true, nurTransportzweck := true } = false := by
  decide

open WaffG.Dokumente in
/-- **Frage:** Meine befristete Waffenbesitzkarte ist abgelaufen; ich habe einen Antrag auf eine
    neue Karte drei Tage nach Ablauf der alten gestellt, weil ich es vergessen hatte. Gilt der Antrag
    als rechtzeitig?
    **Antwort:** Nein, ein nach Ablauf der Gültigkeit eingebrachter Antrag gilt nur als rechtzeitig,
    wenn ein unvorhergesehenes oder unabwendbares Ereignis den Antrag verhinderte und er binnen zwei
    Wochen nach dessen Wegfall gestellt wird (§ 44c Abs 3 WaffG); Vergessen genügt nicht. -/
theorem frage_antrag_vergessen :
    antragRechtzeitig true false false 3 = false ∧
    antragRechtzeitig true true true 3 = true := by
  decide

/-! ## Anzahl und Registrierung -/

open WaffG.Anzahl in
/-- **Frage:** Ich habe seit vier Jahren eine unbefristete Waffenbesitzkarte für zwei Waffen und möchte
    auf fünf erhöhen. Geht das jetzt?
    **Antwort:** Nein, die Erhöhung auf höchstens fünf setzt voraus, dass seit der Ausstellung der
    unbefristeten Bewilligung mindestens fünf Jahre vergangen sind (§ 23 Abs 2 WaffG); nach fünf
    Jahren ja. -/
theorem frage_anzahl_fuenf :
    nachFuenfJahren 4 true = 2 ∧ nachFuenfJahren 5 true = 5 := by
  decide

open WaffG.Anzahl WaffG.AnzahlStufen in
/-- **Frage:** Ich bin Sportschütze, Mitglied in einem Schießverein, und bekomme heute meine unbefristete Waffenbesitzkarte
    für zwei Waffen der Kategorie B. Wie viele Waffen kann ich zehn Jahre später ohne besondere Rechtfertigung höchstens haben,
    und wann frühestens zehn?
    **Antwort (offen, zwei Lesarten):** Die Antwort hängt an einer Frage, die das Gesetz nicht beantwortet: Lässt die Erhöhung nach § 23 Abs 2
    Satz 2 WaffG (auf höchstens fünf nach fünf Jahren) die Frist des Abs 2b Z 2 neu beginnen? *Nach der Lesart des Moduls* (ja) sind
    es nach zehn Jahren höchstens sieben und zehn Waffen frühestens nach zwanzig Jahren; *nach der Gegenlesart* (nein; die fünf Jahre laufen ab der
    unbefristeten Bewilligung bzw. der letzten Festsetzung nach Abs 2b) nach zehn Jahren bis zu neun und zehn frühestens nach fünfzehn Jahren.
    Wer diese Lesart festlegt, ist offen; das Modell entscheidet sie nicht. Gleich in beiden Lesarten: zehn braucht mindestens vier Festsetzungen im Abstand von
    mindestens fünf Jahren, und der Weg nur über Abs 2b (2, 4, 6, 8, 10) dauert zwanzig Jahre. Annahmen: alle vier Voraussetzungen des Abs 2b sind erfüllt; Waffen der Kategorie A, die nach
    § 23 Abs 2 Satz 5 einzurechnen wären, gibt es nicht. Eine glaubhaft gemachte Rechtfertigung (etwa Schießsport nach § 11b)
    kann die Behörde nach Ermessen auch früher eine größere Anzahl erlauben. -/
theorem frage_zehn_waffen_stufen :
    -- Lesart des Moduls (die Erhöhung nach Abs 2 lässt die Frist neu beginnen)
    ((verlauf grundzahl [.erhoehungAbs2 5, schrittAbs2b] = 7 ∧ gesamtjahre [.erhoehungAbs2 5, schrittAbs2b] = 10 ∧
      alleGueltig [.erhoehungAbs2 5, schrittAbs2b] = true) ∧
    (∀ l : List Schritt, alleGueltig l = true → gesamtjahre l ≤ 10 → verlauf grundzahl l ≤ 7) ∧
    (verlauf grundzahl [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b, schrittAbs2b] = 10 ∧
      gesamtjahre [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b, schrittAbs2b] = 20) ∧
    (∀ l : List Schritt, alleGueltig l = true → verlauf grundzahl l = 10 → 20 ≤ gesamtjahre l)) ∧
    -- Gegenlesart (die Erhöhung nach Abs 2 lässt die Frist nicht neu beginnen)
    ((verlauf grundzahl [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b] = 9 ∧
      jahreAbs2b [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b] = 10) ∧
    (verlauf grundzahl [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b, schrittAbs2b] = 10 ∧
      jahreAbs2b [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b, schrittAbs2b] = 15) ∧
    (∀ l : List Schritt, l.all Schritt.gueltig = true → verlauf grundzahl l = 10 → 15 ≤ jahreAbs2b l)) := by
  refine ⟨⟨by decide, ?_, by decide, zehn_braucht_zwanzig_jahre⟩, ⟨by decide, by decide, zehn_braucht_fuenfzehn_jahre_gegenlesart⟩⟩
  intro l hg hj
  have h1 := gesamtjahre_mindestens l hg
  have h2 := verlauf_ab_grundzahl l
  have h3 : l.length ≤ 2 := by omega
  omega

open WaffG.Registrierung WaffG.Kategorien in
/-- **Frage:** Ich kaufe eine Repetierbüchse der Kategorie C im Waffengeschäft. Muss ich sie
    registrieren lassen?
    **Antwort:** Ja, Schusswaffen der Kategorie C sind beim Erwerb unverzüglich bei einem ermächtigten
    Gewerbetreibenden zu registrieren (§ 33 Abs 1 WaffG), es sei denn, die Überlassung dauert nur bis
    zu drei Werktage (§ 33 Abs 7). Besteht ein Waffenverbot gegen Sie, unterbleibt die Registrierung.
    Seit 28. April 2026 brauchen Sie zum Kauf außerdem eine Waffenbesitzkarte, einen Waffenpass oder eine gültige Jagdkarte. -/
theorem frage_registrierung_c :
    registrierung { kategorie := .c } = .registriert ∧
    registrierung { kategorie := .c, ueberlassungWerktage := 3 } = .kurzUeberlassung ∧
    registrierung { kategorie := .c, waffenverbot := true } = .unterlassen .waffenverbot ∧
    WaffG.GewehreKategorieC.ohnePapier.darfErwerben = Grundlagen.Wertung.Wertung.nein ∧ WaffG.GewehreKategorieC.mitJagdkarte.darfErwerben = Grundlagen.Wertung.Wertung.ja := by
  decide

end AustrianLawLean.Fragen.Waffen
