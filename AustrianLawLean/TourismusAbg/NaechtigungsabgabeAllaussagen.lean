import AustrianLawLean.TourismusAbg.Naechtigungsabgabe

/-!
# Allaussagen zu den Nächtigungsabgaben der Länder (Ergänzung zu `TourismusAbg/Naechtigungsabgabe.lean`)

Fassung: wie `TourismusAbg/Naechtigungsabgabe.lean` (RIS, Landesrecht, Fassungen vom 7. Dezember 2026 und die schon kundgemachten Fassungen ab 2027; die Dokumentnummern
`LTI40051516`, `LTI40051515`, `LKT40021098`, `LKT40021099`, `LSB40028520`, `LSB40028747`, `LWI40017989`, `LWI40017990`, `LVB40033106` und die übrigen stehen dort). Dieses Modul fügt **Sätze** und eine Hilfsdefinition (`schritt`, die Rechenschritt von `summe` benennt) hinzu
und ändert keine Definition des Basismoduls. `Naechtigungsabgabe.lean` prüft einzelne Fassungen, Beträge und Geburtsdaten (`decide`); hier stehen Aussagen **für alle Fassungen,
Beträge, Entgelte, Quadratmeter, Nächte, Gästegruppen und Daten**. Keine neue Norm, keine neue Dokumentnummer; die Wortlaute und das Ergebnis der Rechtsprechungsabfrage
stehen im Kopf von `Naechtigungsabgabe.lean`.

Wortlaut, auf den sich die Sätze beziehen (aus dem Kopf von `Naechtigungsabgabe.lean`, dort gegen das RIS geprüft):
* **Tirol, § 6 Abs 1 und 2:** „Die Abgabe für Nächtigungen in Beherbergungsbetrieben beträgt 2,60 Euro je Person und Nächtigung.“ „Die Landesregierung hat durch Verordnung für das Gebiet eines
  Tourismusverbandes die Abgabe höchstens mit fünf Euro festzusetzen, sofern dies zur Erfüllung der Aufgaben des Tourismusverbandes erforderlich ist.“
* **Salzburg, § 5 Abs 2:** „20 % des in Betracht kommenden Höchstbetrages dürfen nicht unterschritten werden.“
* **Wien, § 14:** „Die Ortstaxe beträgt je Aufenthalt im Sinne des § 11 5 vH der Bemessungsgrundlage (§ 12).“ (ab 1. Juli 2027 „8 vH der Bemessungsgrundlage“)
* **Vorarlberg, § 16 Abs 3:** „Die Gästetaxe ist mit höchstens 3,80 Euro je Nächtigung festzusetzen.“
* **Kärnten, § 3 Abs 1 Z 3 K-AAG:** „Jugendliche bis zum Ende des Kalenderjahres, in dem sie das 16. Lebensjahr vollenden“.

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen und in den Fragen)

* **Altersgrenzen:** je höher die Grenze, desto weiter die Befreiung (`unterVollendetem_mono`, `bisEnde_mono`); die Kalenderjahr-Grenze gilt genau bis zum Jahr
  Geburtsjahr plus `n` (`bisEnde_gdw`) und ist innerhalb eines Jahres konstant (`bisEnde_jahresfest`); sie ist nie strenger als die Lesart „noch nicht vollendet“ bei
  gleicher Zahl (`kalenderjahr_nie_strenger`, die Umkehrung gilt nicht: `noch_nicht_vollendet_strenger_beispiel`); „noch nicht vollendet“ heißt nach `Datum.vollendetAmAnfang`
  (§ 903 Satz 1 ABGB): am Geburtstag ist die Befreiung vorbei (`unterVollendetem_gdw`). Im Ländervergleich folgt: Vorarlberg ⊆ Niederösterreich ⊆ Burgenland, Niederösterreich ⊆ Tirol ⊆ Kärnten ⊆ Burgenland
  (`vorarlberg_befreit_dann_noe`, `noe_befreit_dann_burgenland`, `noe_befreit_dann_tirol`, `tirol_befreit_dann_kaernten`, `kaernten_befreit_dann_burgenland`; Befund der Tabelle `abgabe`
  unter der Lesart des Moduls `Naechtigungsabgabe`, keine Aussage der Gesetze).
* **Sätze je Fassung:** kein Satz der Tabelle sinkt mit späterer Fassung (`satz_monoton_in_fassung`), und ein einmal vorhandener Satz bleibt (`satz_bleibt`); Eigenschaften der gelesenen Tabelle.
* **Rahmen der Festsetzung:** Wo das Gesetz den Betrag nennt, ist er ohne Verordnung der Abgabe (`fester_ohne_verordnung`); wo nur ein Höchstbetrag steht, bleibt ohne Festsetzung nur
  `satzUnzulaessig` (`hoechstsatz_braucht_festsetzung`). Genaue Rahmen für alle Beträge und Fassungen: Tirol 2,60 bis 5 Euro (`tirol_rahmen`), Vorarlberg bis 3,80 Euro (`vorarlberg_rahmen`),
  Salzburg 20 vH bis 100 vH des Höchstbetrags mit der Stichtagsgrenze 1. 10. 2026 (`salzburg_rahmen_c`, `salzburg_rahmen_ab`).
* **Wien:** nie ein Betrag je Nacht (`wien_nie_betrag_je_nacht`); die Ortstaxe wächst mit der Fassung (`wienOrtstaxe_monoton_fassung`), ist nie über 8 vH des Entgelts
  (`wienOrtstaxe_hoechstens_entgelt`); die Erhöhung am 1. 7. 2027 ist `e * 3 / 100` oder einen Cent mehr, beide Enden erreicht (`wienOrtstaxe_erhoehung`); die Aufteilung des Entgelts verschiebt die Summe um höchstens einen Cent
  (`wienOrtstaxe_teilen`, Rundung ohne Wortlaut: Lesart).
* **Befreiungsgründe:** Hauptwohnsitz geht vor (`hauptwohnsitz_geht_vor`), ein Grund außerhalb der Liste des Landes ist wirkungslos (`grund_ausserhalb_der_liste_wirkungslos`), einer aus der Liste befreit
  (`grund_aus_der_liste_befreit`); Wehr- und Zivildienst steht nur in zwei Ländern (`wehrdienst_nur_noe_ooe`).
* **Summe:** Die Abgabe einer Gruppe ist linear in den Nächten (`summe_linear_in_naechten`) und sinkt nie mit mehr Nächten (`summe_monoton_in_naechten`); `summe` rechnet alle Nächte mit einer Fassung und einem Tag, ohne Höchstdauer des Aufenthalts (Lesart des Basismoduls).
* **Kärntner Pauschale:** die vier Stufen mit scharfen Grenzen (`kaerntenPauschale_stufen`); Steiermark: geltender Pauschbetrag nie unter dem Gesetz (`stmkPauschale_geltend_nie_unter_gesetz`).

## Nicht bewiesen und Lesarten

* Die Befunde zu Fassungen und Ländervergleich gelten für die **Tabelle des Moduls** (gelesene Bestimmungen, Stand 7. Dezember 2026), nicht für alle Landesgesetze oder künftige Fassungen.
* Die Altersgrenzen ‚bis zum vollendeten N. Lebensjahr‘ sind eine **Lesart** (siehe `## Spannungen` in `Naechtigungsabgabe.lean`); die Sätze zu ihrem Verhältnis zur Kalenderjahr-Grenze und
  zum Geburtstag folgen aus dieser Lesart und aus der Rechenregel des Moduls `Lebensalter`, nicht aus einer Entscheidung.
* Die Rundung der Wiener Ortstaxe (Abrundung auf ganze Cent) ist eine **Lesart** (kein Rundungsschritt im Wortlaut); `wienOrtstaxe_erhoehung`, `wienOrtstaxe_hoechstens_entgelt` und `wienOrtstaxe_teilen` gelten für diese Lesart. Entgelt meint die Bemessungsgrundlage nach § 12 (ohne Umsatzsteuer und Frühstück), in ganzen Cent.
* Die Untergrenze 2,60 Euro im Tiroler Rahmen (`tirol_rahmen`) ist eine Lesart (§ 6 Abs 2 nennt nur das Höchstmaß fünf Euro für die Verordnung); Staffelungen nach Jahreszeit oder Gebiet sind nicht modelliert. Der Vorarlberger Höchstbetrag 3,80 Euro ist der Ausgangswert 2015, der sich nach dem Lebenshaltungskostenindex ändert (Verlautbarung nicht gefunden).
* Die Salzburger Rahmen rechnen mit den Höchstbeträgen im Gesetz (Fassung ab 1. 10. 2024, Mobilitätsbeitrag ab 1. 5. 2025); das Verhältnis zur Verordnung LGBl. Nr. 83/2023 (1,95 und 2,65 Euro) ist ungeklärt (siehe `## Spannungen` in `Naechtigungsabgabe.lean`). Nach jener Lesart wären die Untergrenzen niedriger.
* `summe_linear_in_naechten` folgt aus der Rechenweise von `summe` (ein Tag, eine Fassung für alle Nächte), nicht allein aus „je Nächtigung“. `unterVollendetem_gdw` folgt der Regel des Moduls `Lebensalter` (§ 903 Satz 1 ABGB); die dort vermerkte Gegenmeinung (Ablaufregel) gäbe am Geburtstag ein anderes Ergebnis.
* **Definitionssätze (ausgewiesen):** `fester_ohne_verordnung`, `hoechstsatz_braucht_festsetzung`, `hauptwohnsitz_geht_vor`, `grund_ausserhalb_der_liste_wirkungslos`, `grund_aus_der_liste_befreit`, `wehrdienst_nur_noe_ooe`, `kaerntenPauschale_stufen` und `stmkPauschale_geltend_nie_unter_gesetz` entfalten im Kern die Definitionen; sie sind Absicherung der Tabelle, keine Aussagen über das Gesetz.
* Die Befreiungsgründe werden behauptet, nicht geprüft; die Sätze sagen nur, wie die Tabelle sie behandelt.
* Nicht gezeigt: dass die Verordnungs- und Gemeindesätze (Eingaben) den Höchstsätzen genügen (sie sind Parameter), die Verordnungen der Landesregierung, die Fälligkeit und Haftung.

## Rechtsprechung

Keine eigene; eine Rechtsprechungsabfrage zu den Nächtigungsabgaben steht im Kopf von `Naechtigungsabgabe.lean` (VwGH Ro 2025/13/0005, Ro 2024/13/0021; beide betreffen hier nicht
modellierte Fragen). Kein Satz dieses Moduls ist ein Rechtsprechungssatz.

## Befunde

* **Die Kalenderjahr-Lesart (Tirol, Oberösterreich, Kärnten) befreit nie weniger Gäste als die Lesart „noch nicht vollendet“ bei gleicher Zahl** (`kalenderjahr_nie_strenger`); der Unterschied
  besteht für Gäste, die ihr `n`-tes Lebensjahr im Laufe des Jahres der Nächtigung vollenden (`noch_nicht_vollendet_strenger_beispiel`). Für zwei Länder mit derselben Zahl 15 (Niederösterreich und Tirol) folgt: wer in Niederösterreich befreit ist,
  ist es in Tirol auch (`noe_befreit_dann_tirol`, in der Lesart des Moduls `Naechtigungsabgabe`).
* **Die Wiener Ortstaxe steigt am 1. 7. 2027 um `e * 3 / 100` Cent oder einen Cent mehr** (`wienOrtstaxe_erhoehung`), bei 300 Euro Entgelt um 9 Euro.
* **Die Salzburger Untergrenze der Gemeindesätze steigt mit dem Höchstbetrag am 1. 10. 2026 von 60 auf 70 Cent** (Ortsklasse C) bzw. von 80 auf 100 Cent (Ortsklassen B und A, `salzburg_rahmen_c`, `salzburg_rahmen_ab`); der Mobilitätsbeitrag
  steigt am 1. 5. 2027 von 50 auf 110 Cent.

## Nicht modelliert

Wie in `Naechtigungsabgabe.lean` (Kurabgaben, Pauschalen außer Kärnten und Steiermark, Verordnungen, Aufteilung des Aufkommens); dieses Modul ändert nichts daran.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TourismusAbg.NaechtigungsabgabeAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.TourismusAbg.Naechtigungsabgabe

/-! ## Altersgrenzen -/

/-- Je höher die Grenze ‚bis zum vollendeten N. Lebensjahr‘ (Lesart `unterVollendetem`), desto weiter reicht die Befreiung: Wer bei `n` befreit ist, ist es bei jedem `m ≥ n` (für alle Daten). -/
theorem unterVollendetem_mono {n m : Nat} (h : n ≤ m) (geb tag : Datum)
    (hb : altersBefreit (.unterVollendetem n) geb tag = true) :
    altersBefreit (.unterVollendetem m) geb tag = true := by
  simp only [altersBefreit, decide_eq_true_eq] at hb ⊢
  omega

/-- Wie `unterVollendetem_mono` für die Grenze ‚bis zum Ende des Kalenderjahres, in dem das N. Lebensjahr vollendet wird‘ (Tirol, Oberösterreich, Kärnten). -/
theorem bisEnde_mono {n m : Nat} (h : n ≤ m) (geb tag : Datum)
    (hb : altersBefreit (.bisEndeKalenderjahr n) geb tag = true) :
    altersBefreit (.bisEndeKalenderjahr m) geb tag = true := by
  simp only [altersBefreit, decide_eq_true_eq] at hb ⊢
  omega

/-- Die Befreiung ‚bis zum Ende des Kalenderjahres, in dem das N. Lebensjahr vollendet wird‘ gilt genau dann, wenn das Jahr der Nächtigung nicht nach dem Geburtsjahr plus `n` liegt (Tirol § 4 Abs 1 lit f, Oberösterreich, Kärnten § 3 Abs 1 Z 3; das Modell setzt das Wortlaut-Wort ‚vollenden‘ so um, Lesart). -/
theorem bisEnde_gdw (n : Nat) (geb tag : Datum) :
    altersBefreit (.bisEndeKalenderjahr n) geb tag = true ↔ tag.jahr ≤ geb.jahr + n := by
  simp [altersBefreit]

/-- Innerhalb eines Kalenderjahres ändert sich die Befreiung nach dem Kalenderjahr nicht: Zwei Nächtigungstage desselben Jahres geben dasselbe Ergebnis (für alle Daten). -/
theorem bisEnde_jahresfest (n : Nat) (geb t1 t2 : Datum) (h : t1.jahr = t2.jahr) :
    altersBefreit (.bisEndeKalenderjahr n) geb t1 = altersBefreit (.bisEndeKalenderjahr n) geb t2 := by
  simp [altersBefreit, h]

/-- Die Kalenderjahr-Lesart ist nie strenger als die Lesart ‚noch nicht vollendet‘ bei gleicher Zahl `n`: Wer das `n`-te Lebensjahr noch nicht vollendet hat, ist auch ‚bis zum Ende des Kalenderjahres der Vollendung‘ befreit (für alle Geburtsdaten und Tage). Die Umkehrung gilt nicht (`noch_nicht_vollendet_strenger_beispiel`). -/
theorem kalenderjahr_nie_strenger (n : Nat) (geb tag : Datum)
    (hb : altersBefreit (.unterVollendetem n) geb tag = true) :
    altersBefreit (.bisEndeKalenderjahr n) geb tag = true := by
  simp only [altersBefreit, decide_eq_true_eq] at hb ⊢
  unfold Datum.lebensalter at hb
  split at hb
  · omega
  · dsimp only at hb
    split at hb <;> omega

/-- `unterVollendetem n` ist für ein gültiges Geburtsdatum und einen Tag ab der Geburt genau dann befreit, wenn das `n`-te Lebensjahr nach § 903 Satz 1 ABGB (`Datum.vollendetAmAnfang`, ab Beginn des Geburtstags) noch nicht vollendet ist: Am `n`-ten Geburtstag ist die Befreiung vorbei (Lesart des Moduls `Naechtigungsabgabe`). -/
theorem unterVollendetem_gdw (n : Nat) (geb tag : Datum) (hg : geb.gueltig = true)
    (hle : Datum.le geb tag = true) :
    altersBefreit (.unterVollendetem n) geb tag = true ↔ Datum.vollendetAmAnfang geb tag n = false := by
  have h := Datum.lebensalter_charakterisierung geb tag n hg hle
  simp only [altersBefreit, decide_eq_true_eq]
  cases hv : Datum.vollendetAmAnfang geb tag n <;> simp_all <;> omega


/-! ## Sätze je Fassung -/

/-- Die Sätze der Tabelle `satz` sinken nie, wenn die Fassung später wird: Grundbetrag, Zusatzbeitrag und (wo beide Fassungen einen geltenden Wert kennen) der geltende Wert wachsen für jedes Land und jede Kategorie (für alle Fassungen `m ≤ n`). Das ist eine Eigenschaft der gelesenen Tabelle, keine Aussage des Gesetzes. -/
theorem satz_monoton_in_fassung (l : Land) (k : Kategorie) {m n : Nat} (h : m ≤ n) (s s' : Satz)
    (hs : satz l m k = some s) (hs' : satz l n k = some s') :
    s.gesetz ≤ s'.gesetz ∧ s.zusatz ≤ s'.zusatz ∧ ∀ a b, s.geltend = some a → s'.geltend = some b → a ≤ b := by
  cases l <;> cases k <;> simp only [satz] at hs hs' <;>
    (repeat' (first | split at hs | split at hs'))
  all_goals (try (simp at hs; done))
  all_goals (try (simp at hs'; done))
  all_goals (try dsimp only [Monat] at *)
  all_goals (try (exfalso; omega; done))
  all_goals (obtain rfl := Option.some.inj hs; obtain rfl := Option.some.inj hs')
  all_goals (refine ⟨?_, ?_, ?_⟩ <;> simp <;> omega)

/-- Hat ein Land in der Fassung `m` für eine Kategorie einen Satz, hat es ihn in jeder späteren Fassung wieder (die Tabelle kennt keine Abschaffung einer gelesenen Kategorie; Eigenschaft der Tabelle). -/
theorem satz_bleibt (l : Land) (k : Kategorie) {m n : Nat} (h : m ≤ n) (s : Satz)
    (hs : satz l m k = some s) : ∃ s', satz l n k = some s' := by
  cases l <;> cases k <;> simp only [satz] at hs ⊢ <;>
    (repeat' (first | split at hs | split))
  all_goals (try (simp at hs; done))
  all_goals (try dsimp only [Monat] at *)
  all_goals (try (exfalso; omega; done))
  all_goals (first | exact ⟨_, rfl⟩ | skip)
  all_goals (simp_all)

/-! ## Rahmen der Sätze -/

/-- Wo das Gesetz den Betrag festlegt (Art `fester`) und keine Verordnung einen anderen Satz setzt (`eingabe = none`), ist die Abgabe genau der Betrag nach der gewählten Quelle samt Zusatzbeitrag (für alle Länder, Fassungen und Kategorien, bei vorhandenem Wert der Quelle). (Definitionssatz, ausgewiesen.) -/
theorem fester_ohne_verordnung (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (s : Satz) (b : Nat)
    (hs : satz l m k = some s) (ha : s.art = .fester) (hq : s.massgeblich q = some b) :
    betragOhneBefreiung l m k q none = .betrag b s.zusatz := by
  simp [betragOhneBefreiung, hs, hq, ha]

/-- Wo das Gesetz nur einen Höchstbetrag nennt (Salzburg, Vorarlberg), ergibt das Modell ohne Festsetzung der Gemeinde oder des Verbands nie einen Betrag, sondern `satzUnzulaessig` (ehrlicher Ausgang statt eines erfundenen Satzes). (Definitionssatz, ausgewiesen.) -/
theorem hoechstsatz_braucht_festsetzung (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (s : Satz) (b : Nat)
    (hs : satz l m k = some s) (ha : s.art = .hoechstsatz) (hq : s.massgeblich q = some b) :
    betragOhneBefreiung l m k q none = .satzUnzulaessig := by
  simp [betragOhneBefreiung, hs, hq, ha]

/-- Tirol § 6 Abs 1 und 2: Der Satz für das Gebiet eines Tourismusverbandes ist genau dann zulässig, wenn er zwischen 2,60 und 5 Euro liegt (beide Grenzen eingeschlossen; für alle Fassungen und alle Beträge). -/
theorem tirol_rahmen (m : Monat) (e : Nat) :
    betragOhneBefreiung .tirol m .beherbergung .gesetz (some e) =
      if 260 ≤ e ∧ e ≤ 500 then .betrag e 0 else .satzUnzulaessig := by
  simp [betragOhneBefreiung, satz, Satz.massgeblich]

/-- Vorarlberg § 16 Abs 3: Die Gästetaxe ist ‚mit höchstens 3,80 Euro je Nächtigung festzusetzen‘; das Gesetz nennt keine Untergrenze, das Modell lässt jeden Betrag bis 3,80 Euro zu (der Höchstbetrag ändert sich nach dem Lebenshaltungskostenindex, die Verlautbarung wurde nicht gefunden, siehe Modul `Naechtigungsabgabe`). -/
theorem vorarlberg_rahmen (m : Monat) (e : Nat) :
    betragOhneBefreiung .vorarlberg m .beherbergung .gesetz (some e) =
      if e ≤ 380 then .betrag e 0 else .satzUnzulaessig := by
  simp [betragOhneBefreiung, satz, Satz.massgeblich]

/-- Salzburg § 5 Abs 2 Z 1: Der Satz in Gemeinden ohne Tourismusverband oder mit Ortsklasse C liegt zwischen 20 vH des Höchstbetrags und dem Höchstbetrag, beide Grenzen eingeschlossen (bis 30. 9. 2026 60 bis 300 Cent, ab 1. 10. 2026 70 bis 350 Cent), und der Mobilitätsbeitrag kommt dazu (50 Cent, ab 1. 5. 2027 110 Cent). -/
theorem salzburg_rahmen_c (m : Monat) (e : Nat) :
    betragOhneBefreiung .salzburg m .beherbergung .gesetz (some e) =
      if (if m < 202610 then 60 else 70) ≤ e ∧ e ≤ (if m < 202610 then 300 else 350)
      then .betrag e (if m < 202705 then 50 else 110) else .satzUnzulaessig := by
  unfold betragOhneBefreiung satz Satz.massgeblich
  by_cases h1 : m < 202610 <;> by_cases h2 : m < 202705 <;> simp [h1, h2] <;> omega

/-- Salzburg § 5 Abs 2 Z 2: wie `salzburg_rahmen_c` für Ortsklasse B oder A (bis 30. 9. 2026 80 bis 400 Cent, ab 1. 10. 2026 100 bis 500 Cent). -/
theorem salzburg_rahmen_ab (m : Monat) (e : Nat) :
    betragOhneBefreiung .salzburg m .hoehereOrtsklasse .gesetz (some e) =
      if (if m < 202610 then 80 else 100) ≤ e ∧ e ≤ (if m < 202610 then 400 else 500)
      then .betrag e (if m < 202705 then 50 else 110) else .satzUnzulaessig := by
  unfold betragOhneBefreiung satz Satz.massgeblich
  by_cases h1 : m < 202610 <;> by_cases h2 : m < 202705 <;> simp [h1, h2] <;> omega

/-! ## Wiener Ortstaxe -/

/-- In Wien gibt es keinen Betrag je Nächtigung: Für jeden Gast ergibt `jeNachtPerson` entweder eine Befreiung oder `keinSatz` (nie einen Betrag; die Ortstaxe rechnet `wienOrtstaxe`). -/
theorem wien_nie_betrag_je_nacht (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum) (g : Gast) :
    (∃ w, jeNachtPerson .wien m k q e tag g = .befreit w) ∨ jeNachtPerson .wien m k q e tag g = .keinSatz := by
  unfold jeNachtPerson
  have h : (abgabe .wien).hauptwohnsitzBefreit = false := rfl
  simp only [h, Bool.false_and]
  have hA : altersBefreit (abgabe .wien).altersgrenze g.geburt tag = false := rfl
  simp only [hA]
  cases hg : g.grund with
  | none => right; simp [betragOhneBefreiung, wien_kein_satz]
  | some gr =>
    by_cases hc : (abgabe .wien).gruende.contains gr = true
    · have hm : gr ∈ (abgabe .wien).gruende := by simpa using hc
      left; exact ⟨.grund gr, by simp [hm]⟩
    · have hm : gr ∉ (abgabe .wien).gruende := by simpa using hc
      right; simp [hm, betragOhneBefreiung, wien_kein_satz]

/-- Die Wiener Ortstaxe für dasselbe Entgelt sinkt in einer späteren Fassung nie (5 vH, ab 1. 7. 2027 8 vH; für alle Fassungen und alle Entgelte). -/
theorem wienOrtstaxe_monoton_fassung {m n : Nat} (h : m ≤ n) (e : Nat) :
    wienOrtstaxe m e ≤ wienOrtstaxe n e := by
  unfold wienOrtstaxe
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (wien_satz_monoton h))

/-- Die Wiener Ortstaxe beträgt in keiner Fassung mehr als 8 vH des Entgelts (abgerundet; für alle Fassungen und Entgelte). -/
theorem wienOrtstaxe_hoechstens_entgelt (m : Monat) (e : Nat) : wienOrtstaxe m e ≤ e * 8 / 100 := by
  unfold wienOrtstaxe wienSatz
  by_cases h : m < 202707 <;> simp [h] <;> omega

/-- Die Erhöhung am 1. 7. 2027 von 5 auf 8 vH beträgt für jedes Entgelt `e` (in Cent) mindestens `e * 3 / 100` und höchstens einen Cent mehr (wegen der Abrundung beider Beträge; beide Enden werden erreicht). -/
theorem wienOrtstaxe_erhoehung (e : Nat) :
    e * 3 / 100 ≤ wienOrtstaxe 202707 e - wienOrtstaxe 202706 e ∧
    wienOrtstaxe 202707 e - wienOrtstaxe 202706 e ≤ e * 3 / 100 + 1 := by
  simp only [wienOrtstaxe, wienSatz]
  simp
  omega

/-- Wird das Entgelt auf zwei Rechnungen aufgeteilt und jede für sich abgerundet, ist die Summe der Ortstaxen nie höher und höchstens einen Cent niedriger als die Taxe auf die Gesamtsumme (§ 12: Bemessungsgrundlage ist das Entgelt ‚für den Aufenthalt‘; das Modell rechnet je Aufenthalt, Lesart). -/
theorem wienOrtstaxe_teilen (m : Monat) (a b : Nat) :
    wienOrtstaxe m a + wienOrtstaxe m b ≤ wienOrtstaxe m (a + b) ∧
    wienOrtstaxe m (a + b) ≤ wienOrtstaxe m a + wienOrtstaxe m b + 1 := by
  unfold wienOrtstaxe wienSatz
  by_cases h : m < 202707 <;> simp [h] <;> omega

/-! ## Befreiungsgründe -/

/-- Wo das Land den Hauptwohnsitz befreit, ist ein Gast mit Hauptwohnsitz in der Gemeinde immer befreit, vor Alter, Grund und Satz (für alle Fassungen, Sätze und Tage). (Definitionssatz, ausgewiesen.) -/
theorem hauptwohnsitz_geht_vor (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum) (g : Gast)
    (hw : (abgabe l).hauptwohnsitzBefreit = true) (hg : g.hauptwohnsitzInGemeinde = true) :
    jeNachtPerson l m k q e tag g = .befreit .hauptwohnsitz := by
  simp [jeNachtPerson, hw, hg]

/-- Ein behaupteter Befreiungsgrund, den das Land nicht nennt, ändert nichts: Das Ergebnis ist dasselbe wie ohne Grund (für alle Länder und Gründe außerhalb der Liste des Landes). (Definitionssatz, ausgewiesen.) -/
theorem grund_ausserhalb_der_liste_wirkungslos (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum)
    (geb : Datum) (hw : Bool) (gr : Grund) (h : (abgabe l).gruende.contains gr = false) :
    jeNachtPerson l m k q e tag ⟨geb, hw, some gr⟩ = jeNachtPerson l m k q e tag ⟨geb, hw, none⟩ := by
  have hm : gr ∉ (abgabe l).gruende := by simpa using h
  simp [jeNachtPerson, hm]

/-- Ein Grund aus der Liste des Landes befreit einen nach Alter nicht befreiten Gast ohne Hauptwohnsitzbefreiung (der Grund wird nicht geprüft, sondern behauptet, siehe Annahme 4 des Moduls `Naechtigungsabgabe`). (Definitionssatz, ausgewiesen.) -/
theorem grund_aus_der_liste_befreit (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum)
    (geb : Datum) (gr : Grund) (h : (abgabe l).gruende.contains gr = true)
    (hA : altersBefreit (abgabe l).altersgrenze geb tag = false) :
    jeNachtPerson l m k q e tag ⟨geb, false, some gr⟩ = .befreit (.grund gr) := by
  have hm : gr ∈ (abgabe l).gruende := by simpa using h
  simp [jeNachtPerson, hm, hA]

/-- Wehr- und Zivildienst steht nur in Niederösterreich und Oberösterreich in der Liste der Befreiungsgründe (Tabelle der gelesenen Bestimmungen, keine Aussage über andere Länder). (Definitionssatz, ausgewiesen.) -/
theorem wehrdienst_nur_noe_ooe (l : Land) :
    (abgabe l).gruende.contains .wehrZivildienst = true ↔ (l = .niederoesterreich ∨ l = .oberoesterreich) := by
  cases l <;> decide

/-! ## Pauschale -/

/-- § 4 Abs 2 K-AAG: Die vier Pauschalbeträge gelten genau für bis zu 30, bis zu 60, bis zu 90 und mehr als 90 Quadratmeter (beide Seiten jeder Grenze, für jede Fläche). (Definitionssatz, ausgewiesen.) -/
theorem kaerntenPauschale_stufen (qm : Nat) :
    (kaerntenPauschale qm = 27000 ↔ qm ≤ 30) ∧ (kaerntenPauschale qm = 54000 ↔ 30 < qm ∧ qm ≤ 60) ∧
    (kaerntenPauschale qm = 81000 ↔ 60 < qm ∧ qm ≤ 90) ∧ (kaerntenPauschale qm = 108000 ↔ 90 < qm) := by
  unfold kaerntenPauschale
  by_cases h1 : qm ≤ 30 <;> by_cases h2 : qm ≤ 60 <;> by_cases h3 : qm ≤ 90 <;> simp [h1, h2, h3] <;> omega

/-- Der geltende Pauschbetrag der Steiermark ist zu jeder Fassung bekannt und nie niedriger als der Betrag im Gesetz. (Definitionssatz, ausgewiesen.) -/
theorem stmkPauschale_geltend_nie_unter_gesetz (m : Monat) : ∃ g, (stmkPauschale m).2 = some g ∧ (stmkPauschale m).1 ≤ g := by
  unfold stmkPauschale
  by_cases h : m < 202701 <;> simp [h]

/-! ## Summe über Gäste und Nächte -/

/-- Ein Schritt der Summe aus `summe` (gleiche Rechnung, als eigene Funktion benannt). -/
def schritt (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum) (n : Nat)
    (acc : Option Nat) (g : Gast) : Option Nat :=
  match acc with
  | none => none
  | some a =>
    match jeNachtPerson l m k q e tag g with
    | .befreit _ => some a
    | .betrag h z => some (a + n * (h + z))
    | _ => none

/-- Hilfssatz: `summe` ist die Faltung der Schritte (`schritt`). -/
theorem summe_eq_foldl (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum) (n : Nat) (gs : List Gast) :
    summe l m k q e tag n gs = gs.foldl (schritt l m k q e tag n) (some 0) := rfl

/-- Hilfssatz: Nach einem Fehler (`none`) bleibt die Summe `none`. -/
theorem foldl_schritt_none (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum) (n : Nat)
    (gs : List Gast) : gs.foldl (schritt l m k q e tag n) none = none := by
  induction gs with
  | nil => rfl
  | cons g gs ih => simpa [schritt] using ih

/-- Hilfssatz: Die Summe für `n` Nächte ist das `n`-fache der Summe für eine Nacht, auch mit Anfangswert `a`. -/
theorem foldl_schritt (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum)
    (gs : List Gast) (n a : Nat) :
    gs.foldl (schritt l m k q e tag n) (some a) =
      (gs.foldl (schritt l m k q e tag 1) (some 0)).map (fun s => a + n * s) := by
  induction gs generalizing a n with
  | nil => simp
  | cons g gs ih =>
    simp only [List.foldl_cons]
    cases hj : jeNachtPerson l m k q e tag g with
    | befreit w =>
      have h1 : schritt l m k q e tag n (some a) g = some a := by simp [schritt, hj]
      have h2 : schritt l m k q e tag 1 (some 0) g = some 0 := by simp [schritt, hj]
      rw [h1, h2, ih]
    | betrag h z =>
      have h1 : schritt l m k q e tag n (some a) g = some (a + n * (h + z)) := by simp [schritt, hj]
      have h2 : schritt l m k q e tag 1 (some 0) g = some (0 + 1 * (h + z)) := by simp [schritt, hj]
      rw [h1, h2, ih, ih 1 (0 + 1 * (h + z))]
      cases gs.foldl (schritt l m k q e tag 1) (some 0) with
      | none => simp
      | some s => simp only [Option.map_some]; congr 1; simp only [Nat.one_mul, Nat.zero_add, Nat.mul_add]; omega
    | satzUnzulaessig =>
      have h1 : schritt l m k q e tag n (some a) g = none := by simp [schritt, hj]
      have h2 : schritt l m k q e tag 1 (some 0) g = none := by simp [schritt, hj]
      rw [h1, h2, foldl_schritt_none, foldl_schritt_none]; rfl
    | keinSatz =>
      have h1 : schritt l m k q e tag n (some a) g = none := by simp [schritt, hj]
      have h2 : schritt l m k q e tag 1 (some 0) g = none := by simp [schritt, hj]
      rw [h1, h2, foldl_schritt_none, foldl_schritt_none]; rfl
    | wertUnbekannt =>
      have h1 : schritt l m k q e tag n (some a) g = none := by simp [schritt, hj]
      have h2 : schritt l m k q e tag 1 (some 0) g = none := by simp [schritt, hj]
      rw [h1, h2, foldl_schritt_none, foldl_schritt_none]; rfl

/-- Die Abgabe einer Gästegruppe für `n` Nächte ist das `n`-fache der Abgabe für eine Nacht (oder in beiden Fällen unbestimmt): Die Abgabe wird ‚je Nächtigung‘ erhoben (für alle Gruppen, Länder und Nächtezahlen). -/
theorem summe_linear_in_naechten (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum)
    (n : Nat) (gs : List Gast) :
    summe l m k q e tag n gs = (summe l m k q e tag 1 gs).map (fun s => n * s) := by
  rw [summe_eq_foldl, summe_eq_foldl, foldl_schritt]
  simp

/-- Mehr Nächte kosten nie weniger (für jede Gästegruppe, wenn beide Summen bestimmt sind). -/
theorem summe_monoton_in_naechten (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum)
    {n n' : Nat} (h : n ≤ n') (gs : List Gast) (s s' : Nat)
    (hs : summe l m k q e tag n gs = some s) (hs' : summe l m k q e tag n' gs = some s') : s ≤ s' := by
  rw [summe_linear_in_naechten] at hs hs'
  cases h1 : summe l m k q e tag 1 gs with
  | none => simp [h1] at hs
  | some x =>
    simp [h1] at hs hs'
    subst hs; subst hs'
    exact Nat.mul_le_mul_right _ h

/-! ## Altersgrenzen im Ländervergleich -/

/-- Wer ‚bis zum Ende des Kalenderjahres der Vollendung des `n`-ten Lebensjahres‘ befreit ist, hat das `n+1`-te Lebensjahr noch nicht vollendet (für alle Daten). -/
theorem bisEnde_in_unterVollendetem (n : Nat) (geb tag : Datum)
    (hb : altersBefreit (.bisEndeKalenderjahr n) geb tag = true) :
    altersBefreit (.unterVollendetem (n + 1)) geb tag = true := by
  simp only [altersBefreit, decide_eq_true_eq] at hb ⊢
  unfold Datum.lebensalter
  split
  · omega
  · dsimp only
    split <;> omega

/-- Wer in Vorarlberg (bis 14) nach dem Alter befreit ist, ist es in Niederösterreich (bis 15) auch (für alle Gäste und Tage). -/
theorem vorarlberg_befreit_dann_noe (geb tag : Datum)
    (h : altersBefreit (abgabe .vorarlberg).altersgrenze geb tag = true) :
    altersBefreit (abgabe .niederoesterreich).altersgrenze geb tag = true :=
  unterVollendetem_mono (by decide) geb tag h

/-- Wer in Niederösterreich (bis 15) nach dem Alter befreit ist, ist es im Burgenland (bis 18) auch. -/
theorem noe_befreit_dann_burgenland (geb tag : Datum)
    (h : altersBefreit (abgabe .niederoesterreich).altersgrenze geb tag = true) :
    altersBefreit (abgabe .burgenland).altersgrenze geb tag = true :=
  unterVollendetem_mono (by decide) geb tag h

/-- Wer in Niederösterreich (noch nicht 15 Jahre) befreit ist, ist es in Tirol (Kalenderjahr der Vollendung des 15. Lebensjahres) auch. -/
theorem noe_befreit_dann_tirol (geb tag : Datum)
    (h : altersBefreit (abgabe .niederoesterreich).altersgrenze geb tag = true) :
    altersBefreit (abgabe .tirol).altersgrenze geb tag = true :=
  kalenderjahr_nie_strenger 15 geb tag h

/-- Wer in Tirol (Kalenderjahr der Vollendung des 15. Lebensjahres) nach dem Alter befreit ist, ist es in Kärnten (16. Lebensjahr) auch. -/
theorem tirol_befreit_dann_kaernten (geb tag : Datum)
    (h : altersBefreit (abgabe .tirol).altersgrenze geb tag = true) :
    altersBefreit (abgabe .kaernten).altersgrenze geb tag = true :=
  bisEnde_mono (by decide) geb tag h

/-- Wer in Kärnten (Kalenderjahr der Vollendung des 16. Lebensjahres) nach dem Alter befreit ist, ist es im Burgenland (bis 18) auch. -/
theorem kaernten_befreit_dann_burgenland (geb tag : Datum)
    (h : altersBefreit (abgabe .kaernten).altersgrenze geb tag = true) :
    altersBefreit (abgabe .burgenland).altersgrenze geb tag = true := by
  have := bisEnde_in_unterVollendetem 16 geb tag h
  exact unterVollendetem_mono (by decide) geb tag this

/-! ## Beispiele zu den Sätzen (jeder Satz an Zahlen angewendet) -/

/-- Beispiel zu `unterVollendetem_mono`: Ein Kind, geboren 1. 8. 2012, ist am 1. 2. 2026 13 Jahre alt: in Vorarlberg (bis 14) befreit, daher auch bei Grenze 15. -/
example : altersBefreit (.unterVollendetem 15) ⟨2012, 8, 1⟩ ⟨2026, 2, 1⟩ = true :=
  unterVollendetem_mono (by decide) _ _ (by decide : altersBefreit (.unterVollendetem 14) ⟨2012, 8, 1⟩ ⟨2026, 2, 1⟩ = true)

/-- Beispiel zu `bisEnde_mono`: Geboren 1. 8. 2011, am 31. 12. 2026 in Tirol (Kalenderjahr des 15. Lebensjahres) befreit, daher auch in Kärnten (16). -/
example : altersBefreit (.bisEndeKalenderjahr 16) ⟨2011, 8, 1⟩ ⟨2026, 12, 31⟩ = true :=
  bisEnde_mono (by decide) _ _ (by decide : altersBefreit (.bisEndeKalenderjahr 15) ⟨2011, 8, 1⟩ ⟨2026, 12, 31⟩ = true)

/-- Beispiel zu `bisEnde_gdw` und `bisEnde_jahresfest` (Kärnten, geboren 1. 8. 2011, Grenze 16): am 31. 12. 2027 noch befreit, am 1. 1. 2028 nicht mehr; der 1. 1. und der 31. 12. 2027 geben dasselbe Ergebnis. -/
theorem bisEnde_beispiel :
    altersBefreit (.bisEndeKalenderjahr 16) ⟨2011, 8, 1⟩ ⟨2027, 12, 31⟩ = true ∧
    altersBefreit (.bisEndeKalenderjahr 16) ⟨2011, 8, 1⟩ ⟨2028, 1, 1⟩ = false ∧
    altersBefreit (.bisEndeKalenderjahr 16) ⟨2011, 8, 1⟩ ⟨2027, 1, 1⟩ = altersBefreit (.bisEndeKalenderjahr 16) ⟨2011, 8, 1⟩ ⟨2027, 12, 31⟩ := by
  decide

/-- Die Umkehrung von `kalenderjahr_nie_strenger` gilt nicht: Geboren 1. 1. 2011 ist man am 31. 12. 2026 genau 15 Jahre alt (nach der Lesart ‚noch nicht 15‘ nicht befreit), aber im Kalenderjahr 2026 der Vollendung des 15. Lebensjahres noch befreit (Tirol, Oberösterreich). -/
theorem noch_nicht_vollendet_strenger_beispiel :
    altersBefreit (.unterVollendetem 15) ⟨2011, 1, 1⟩ ⟨2026, 12, 31⟩ = false ∧
    altersBefreit (.bisEndeKalenderjahr 15) ⟨2011, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by
  decide

/-- Beispiel zu `unterVollendetem_gdw`: Geboren 1. 8. 2011 ist man am 31. 7. 2026 noch befreit (bei Grenze 15), am 15. Geburtstag (1. 8. 2026) nicht mehr. -/
theorem geburtstag_beispiel :
    altersBefreit (.unterVollendetem 15) ⟨2011, 8, 1⟩ ⟨2026, 7, 31⟩ = true ∧
    altersBefreit (.unterVollendetem 15) ⟨2011, 8, 1⟩ ⟨2026, 8, 1⟩ = false ∧
    Datum.vollendetAmAnfang ⟨2011, 8, 1⟩ ⟨2026, 8, 1⟩ 15 = true := by
  decide

/-- Beispiel zu `satz_monoton_in_fassung`: Niederösterreich, Nicht-Kurortgemeinde, von 2,60 Euro (Fassung Dezember 2026) auf 2,70 Euro (ab 1. 1. 2027). -/
example : 260 ≤ 270 :=
  (satz_monoton_in_fassung .niederoesterreich .beherbergung (m := 202612) (n := 202701) (by decide)
    ⟨.fester, 260, some 260, 0, 0, 2, none⟩ ⟨.fester, 270, some 270, 0, 0, 2, none⟩ rfl rfl).1

/-- Beispiel zu `satz_monoton_in_fassung` (Zusatzbeitrag): Salzburg, Mobilitätsbeitrag von 0,50 Euro (April 2027) auf 1,10 Euro (Mai 2027). -/
example : 50 ≤ 110 :=
  (satz_monoton_in_fassung .salzburg .beherbergung (m := 202704) (n := 202705) (by decide)
    ⟨.hoechstsatz, 350, none, 50, 20, 1, none⟩ ⟨.hoechstsatz, 350, none, 110, 20, 1, none⟩ rfl rfl).2.1

/-- Beispiel zu `satz_bleibt`: Kärnten hat ab 1. 11. 2026 einen Satz und hat ihn auch im Februar 2027. -/
example : ∃ s', satz .kaernten 202702 .beherbergung = some s' :=
  satz_bleibt .kaernten .beherbergung (m := 202611) (by decide) _ rfl

/-- Beispiel zu `fester_ohne_verordnung`: Niederösterreich, Kurortgemeinde, ab 1. 1. 2027 3,10 Euro ohne Verordnung. -/
example : betragOhneBefreiung .niederoesterreich 202701 .kurortgemeinde .gesetz none = .betrag 310 0 :=
  fester_ohne_verordnung .niederoesterreich 202701 .kurortgemeinde .gesetz ⟨.fester, 310, some 310, 0, 0, 2, none⟩ 310 rfl rfl rfl

/-- Beispiel zu `hoechstsatz_braucht_festsetzung`: Vorarlberg ohne Festsetzung der Gemeinde. -/
example : betragOhneBefreiung .vorarlberg 202701 .beherbergung .gesetz none = .satzUnzulaessig :=
  hoechstsatz_braucht_festsetzung .vorarlberg 202701 .beherbergung .gesetz ⟨.hoechstsatz, 380, none, 0, 0, 1, none⟩ 380 rfl rfl rfl

/-- Beispiel zu `tirol_rahmen`: beide Enden (260 und 500 Cent) zulässig, 259 und 501 nicht. -/
theorem tirol_rahmen_beispiel :
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 259) = .satzUnzulaessig ∧
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 260) = .betrag 260 0 ∧
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 500) = .betrag 500 0 ∧
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 501) = .satzUnzulaessig := by
  simp only [tirol_rahmen]; decide

/-- Beispiel zu `vorarlberg_rahmen`: 380 Cent zulässig, 381 nicht. -/
theorem vorarlberg_rahmen_beispiel :
    betragOhneBefreiung .vorarlberg 202702 .beherbergung .gesetz (some 0) = .betrag 0 0 ∧
    betragOhneBefreiung .vorarlberg 202702 .beherbergung .gesetz (some 380) = .betrag 380 0 ∧
    betragOhneBefreiung .vorarlberg 202702 .beherbergung .gesetz (some 381) = .satzUnzulaessig := by
  simp only [vorarlberg_rahmen]; decide

/-- Beispiel zu `salzburg_rahmen_c` und `salzburg_rahmen_ab` an der Stichtagsgrenze 1. 10. 2026: 65 Cent waren im September 2026 (Untergrenze 60) zulässig, im Oktober (Untergrenze 70) nicht; Ortsklasse B: Untergrenze 80, ab Oktober 100 Cent. -/
theorem salzburg_rahmen_beispiel :
    betragOhneBefreiung .salzburg 202609 .beherbergung .gesetz (some 65) = .betrag 65 50 ∧
    betragOhneBefreiung .salzburg 202610 .beherbergung .gesetz (some 65) = .satzUnzulaessig ∧
    betragOhneBefreiung .salzburg 202609 .hoehereOrtsklasse .gesetz (some 80) = .betrag 80 50 ∧
    betragOhneBefreiung .salzburg 202610 .hoehereOrtsklasse .gesetz (some 99) = .satzUnzulaessig ∧
    betragOhneBefreiung .salzburg 202610 .hoehereOrtsklasse .gesetz (some 500) = .betrag 500 50 ∧
    betragOhneBefreiung .salzburg 202609 .beherbergung .gesetz (some 300) = .betrag 300 50 ∧
    betragOhneBefreiung .salzburg 202609 .beherbergung .gesetz (some 301) = .satzUnzulaessig ∧
    betragOhneBefreiung .salzburg 202705 .beherbergung .gesetz (some 70) = .betrag 70 110 := by
  simp only [salzburg_rahmen_c, salzburg_rahmen_ab]; decide

/-- Beispiel zu `wien_nie_betrag_je_nacht`: Ein achtjähriges Kind in Wien im Februar 2027 ist weder befreit noch hat es einen Satz je Nacht. -/
example : jeNachtPerson .wien 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨2018, 9, 1⟩, false, none⟩ = .keinSatz := by
  decide

/-- Beispiel zu `wienOrtstaxe_monoton_fassung` und `wienOrtstaxe_hoechstens_entgelt`: 300 Euro Entgelt: 15 Euro vor, 24 Euro ab dem 1. 7. 2027, nie mehr als 8 vH. -/
theorem wien_fassung_beispiel :
    wienOrtstaxe 202706 30000 = 1500 ∧ wienOrtstaxe 202707 30000 = 2400 ∧ 1500 ≤ 2400 ∧ wienOrtstaxe 202707 30000 ≤ 30000 * 8 / 100 := by
  decide

/-- Beispiel zu `wienOrtstaxe_erhoehung`, beide Enden: Bei 20 Cent Entgelt kostet die Erhöhung 0 (gleich `20 * 3 / 100`), bei 25 Cent 1 Cent (gleich `25 * 3 / 100 + 1`). -/
theorem wien_erhoehung_enden :
    wienOrtstaxe 202707 20 - wienOrtstaxe 202706 20 = 20 * 3 / 100 ∧
    wienOrtstaxe 202707 25 - wienOrtstaxe 202706 25 = 25 * 3 / 100 + 1 := by
  decide

/-- Beispiel zu `wienOrtstaxe_teilen`, beide Enden: Zweimal 20 Cent ergeben bei 5 vH ohne Verlust 2 Cent wie 40 Cent zusammen; 19 und 1 Cent ergeben 0, zusammen 20 Cent aber 1 Cent. -/
theorem wien_teilen_enden :
    wienOrtstaxe 202702 20 + wienOrtstaxe 202702 20 = wienOrtstaxe 202702 (20 + 20) ∧
    wienOrtstaxe 202702 19 + wienOrtstaxe 202702 1 + 1 = wienOrtstaxe 202702 (19 + 1) ∧
    wienOrtstaxe 202708 13 + wienOrtstaxe 202708 12 + 1 = wienOrtstaxe 202708 (13 + 12) := by
  decide

/-- Beispiel zu `hauptwohnsitz_geht_vor`: Ein Gast mit Hauptwohnsitz in der Gemeinde in Niederösterreich ist befreit; im Burgenland (Hauptwohnsitz nicht befreit) zahlt er. -/
theorem hauptwohnsitz_beispiel :
    jeNachtPerson .niederoesterreich 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨1985, 1, 1⟩, true, none⟩ = .befreit .hauptwohnsitz ∧
    jeNachtPerson .burgenland 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨1985, 1, 1⟩, true, none⟩ = .betrag 450 0 := by
  decide

/-- Beispiel zu `grund_ausserhalb_der_liste_wirkungslos` und `grund_aus_der_liste_befreit`: Ein behaupteter Wehrdienst befreit in Niederösterreich, in Tirol steht er nicht in der Liste und der Gast zahlt 2,60 Euro. -/
theorem wehrdienst_beispiel :
    jeNachtPerson .niederoesterreich 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨1995, 1, 1⟩, false, some .wehrZivildienst⟩ = .befreit (.grund .wehrZivildienst) ∧
    jeNachtPerson .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨1995, 1, 1⟩, false, some .wehrZivildienst⟩ = .betrag 260 0 := by
  rw [grund_aus_der_liste_befreit .niederoesterreich _ _ _ _ _ _ _ (by decide) (by decide),
    grund_ausserhalb_der_liste_wirkungslos .tirol _ _ _ _ _ _ _ _ (by decide)]
  decide

/-- Beispiel zu `wehrdienst_nur_noe_ooe`: Tirol und Wien kennen den Grund nicht, Oberösterreich schon. -/
example : (abgabe .tirol).gruende.contains .wehrZivildienst = false ∧ (abgabe .oberoesterreich).gruende.contains .wehrZivildienst = true := by
  decide

/-- Beispiel zu `kaerntenPauschale_stufen`, beide Seiten jeder Grenze: 30, 31, 60, 61, 90 und 91 Quadratmeter. -/
theorem pauschale_grenzen_beispiel :
    kaerntenPauschale 30 = 27000 ∧ kaerntenPauschale 31 = 54000 ∧ kaerntenPauschale 60 = 54000 ∧
    kaerntenPauschale 61 = 81000 ∧ kaerntenPauschale 90 = 81000 ∧ kaerntenPauschale 91 = 108000 := by
  decide

/-- Beispiel zu `stmkPauschale_geltend_nie_unter_gesetz`: ab 1. 1. 2027 132,20 Euro gegen 120 Euro im Gesetz. -/
example : (stmkPauschale 202701).1 ≤ 13220 := (stmkPauschale_geltend_nie_unter_gesetz 202701).elim fun g h => by
  have : g = 13220 := by simpa [stmkPauschale] using h.1.symm
  subst this; exact h.2

/-- Beispiel zu `summe_linear_in_naechten` und `summe_monoton_in_naechten`: Zwei Erwachsene und ein achtjähriges Kind in Tirol im Februar 2027: für eine Nacht 5,20 Euro, für drei Nächte 15,60 Euro (das Kind ist befreit; Satz im Gesetz, ohne Verordnung des Verbands). -/
theorem summe_tirol_beispiel :
    summe .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ 1 [⟨⟨1985, 1, 1⟩, false, none⟩, ⟨⟨1987, 1, 1⟩, false, none⟩, ⟨⟨2018, 9, 1⟩, false, none⟩] = some 520 ∧
    summe .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ 3 [⟨⟨1985, 1, 1⟩, false, none⟩, ⟨⟨1987, 1, 1⟩, false, none⟩, ⟨⟨2018, 9, 1⟩, false, none⟩] = some (3 * 520) := by
  decide

/-- Beispiel zu `bisEnde_in_unterVollendetem` und den Länderketten: Geboren 1. 1. 2009 ist man am 1. 6. 2026 17 Jahre alt: im Burgenland (bis 18) befreit, in Kärnten (bis zum Kalenderjahr des 16. Lebensjahres, 2025) nicht. Geboren 31. 12. 2010: am 1. 6. 2026 15 Jahre alt, in Kärnten (Jahr 2026 ≤ 2026) und im Burgenland befreit. -/
theorem laender_kette_beispiel :
    altersBefreit (abgabe .burgenland).altersgrenze ⟨2009, 1, 1⟩ ⟨2026, 6, 1⟩ = true ∧
    altersBefreit (abgabe .kaernten).altersgrenze ⟨2009, 1, 1⟩ ⟨2026, 6, 1⟩ = false ∧
    altersBefreit (abgabe .kaernten).altersgrenze ⟨2010, 12, 31⟩ ⟨2026, 6, 1⟩ = true ∧
    altersBefreit (abgabe .burgenland).altersgrenze ⟨2010, 12, 31⟩ ⟨2026, 6, 1⟩ = true := by
  decide

end AustrianLawLean.TourismusAbg.NaechtigungsabgabeAllaussagen
