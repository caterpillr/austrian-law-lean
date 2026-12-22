import AustrianLawLean.UGB.OGGesellschafterpflichten
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.DatumJahre

/-!
# Offene Gesellschaft, §§ 110 bis 113 UGB: Allaussagen zu Ersatz, Zinsen, Wettbewerbsverbot, Beschluss und Verjährung

Fassung: wie `OGGesellschafterpflichten` (RIS, geltende Fassung vom 16. Dezember 2026, UGB, Gesetzesnummer `10001702`: § 110 `NOR40069826`, § 111 `NOR40069827`,
§ 112 `NOR40165278`, § 113 `NOR40165279`). Dieses Modul zitiert keinen neuen Normtext; die Wortlaute stehen im Kopf von `OGGesellschafterpflichten`.

`OGGesellschafterpflichten` prüft seine Definitionen an einzelnen Werten (`decide`). Dieses Modul beweist, was dort nur an Beispielen steht, **für alle Eingaben**:

* **Ersatzansprüche (§ 110):** Wer unmittelbar durch die Geschäftsführung Verluste erleidet, hat den Anspruch, gleich wie die Wertung zu den untrennbaren Gefahren ausgeht
  (`verlustersatz_unmittelbar`); der Anspruch besteht genau dann, wenn eine der beiden Voraussetzungen feststeht (`verlustersatz_besteht_gdw`); jede der drei Ersatzfunktionen ist in
  der offenen Wertung monoton (`aufwendungsersatz_monoton`, `verlustersatz_monoton`, `vorschuss_monoton`).
* **Zinsen (§§ 110 Abs 2, 111 Abs 1):** Die Zinsen wachsen mit Kapital, Satz und Tagen (`og_zinsen_mono`); ein volles Jahr (365 Tage) ergibt `Kapital · Satz / 10 000`
  (`zinsen_ein_jahr`), bei höchstens 100 % und höchstens 365 Tagen nie mehr als das Kapital (`zinsen_hoechstens_kapital`). **Teilt man den Zeitraum, rundet jeder Teil für sich ab:** die Summe
  der Teile ist nie größer als die Zinsen für den ganzen Zeitraum und um höchstens einen Cent kleiner (`zinsen_teilung`; Lesart: das Gesetz sagt zur Rundung nichts, siehe
  `OGGesellschafterpflichten`). Die Tage sind über Zwischentermine additiv (`zinstage_additiv`). Ein späterer Beginn gibt nie mehr Zinsen (`verzugszinsen_beginn_spaeter`).
* **Pflichten (§ 112 Abs 1):** Die Pflicht nach Satz 1 ist genau dann erfüllt, wenn alle drei Teile erfüllt sind; sie ist verletzt, sobald ein Teil feststeht verletzt ist, auch wenn die anderen
  offen sind (`pflichten_nein_gdw`, ‚feststehend schlägt offen‘). Zur Gleichbehandlung (Satz 2) gibt das Modell genau dann `ja`, wenn gleich behandelt wurde (`gleichbehandlung_ja_gdw`).
* **Wettbewerbsverbot (§ 112 Abs 2 und 3):** Für Geschäfte im Geschäftszweig entscheidet allein die Einwilligung aller (`einwilligung_geschaeftszweig`); die Fiktion des Abs 3
  gilt nur für die Teilnahme als unbeschränkt haftender Gesellschafter (`einwilligung_teilnahme`, `einwilligung_fiktion_nur_teilnahme`; Lesart des Wortlauts, ohne Rechtssatz). Verboten ist eine Handlung genau dann, wenn Abs 2 sie erfasst und
  keine Einwilligung vorliegt (`wettbewerb_verboten_gdw`); die Einwilligung aller macht jede Handlung unverboten (`wettbewerb_einwilligung_aller`).
* **Folgen (§ 113):** Die Wahl besteht genau bei einer Verletzung und umfasst genau zwei Möglichkeiten (`wahlmoeglichkeiten_bei_verletzung`); die Folge des Eintrittsrechts unterscheidet eigene und fremde
  Rechnung (`eintrittsfolge_injektiv`). Die Stimme des verletzenden Gesellschafters ändert den Beschluss nach Abs 2 nie (`geltendmachung_verletzer_stimme_egal`); bleibt kein anderer Gesellschafter,
  ist es offen (`geltendmachung_nur_verletzer_offen`).
* **Verjährung (§ 113 Abs 3):** Die Frist läuft nie vor dem rechnerischen Ende ab (`fristAbgelaufen_nein_bis_rechnerisch`); ist sie einmal abgelaufen, bleibt sie es (`fristAbgelaufen_mono`,
  `verjaehrung_mono`). Die Fünfjahresfrist gilt „ohne Rücksicht auf diese Kenntnis“: Ist sie abgelaufen, ist der Anspruch verjährt, gleich welche Kenntnis vorliegt oder nicht (`verjaehrung_langfrist_ohne_kenntnis`);
  eine bekannte Kenntnis kann die Verjährung nur früher herbeiführen (`verjaehrung_kenntnis_nie_spaeter`). Rechnerisch (vor der Verschiebung auf einen Werktag) ist die Dreimonatsfrist 89 bis 92 Tage, die Fünfjahresfrist 1 825 bis 1 827 Tage lang
  (`kurzfrist_laenge`, `langfrist_laenge`).

Die Sätze, die nur eine Definition entfalten, sind im Docstring als ‚ausgewiesen‘ gekennzeichnet und zählen nicht als Befund.

## Ausgewiesene Entfaltungen (keine Befunde)

`einwilligung_geschaeftszweig`, `einwilligung_teilnahme`, `einwilligung_fiktion_nur_teilnahme` (die Fiktion des Abs 3 nur bei der Teilnahme; Lesart des Wortlauts), `pflichten_ja_gdw`, `pflichten_nein_gdw`, `pflichten_offen_gdw`
(‚feststehend schlägt offen‘), `gleichbehandlung_ja_gdw`, `gleichbehandlung_nein_gdw`, `eintrittsfolge_injektiv`.

## Spannungen

Keine eigenen: Dieses Modul beweist nur Sätze über `OGGesellschafterpflichten`; dessen Wortlautfragen und Lesarten bleiben dort (Rundung der Zinsen, Zählweise der Zinstage, Kleene-Verknüpfung der Pflichten).

## Befunde

* **Ersatz bei Verlusten hängt an der unmittelbaren Verursachung (`OGGesellschafterpflichtenAllaussagen.verlustersatz_unmittelbar`, `OGGesellschafterpflichtenAllaussagen.verlustersatz_besteht_gdw`).**
* **Zinsen für geteilte Zeiträume: Summe der Teile höchstens der Gesamtzins, höchstens ein Cent weniger (`OGGesellschafterpflichtenAllaussagen.zinsen_teilung`).** Annahme: abgerundete Cent, 365 Tage, Zinssatz als Eingabe.
* **Die Einwilligung aller macht jede Handlung unverboten (`OGGesellschafterpflichtenAllaussagen.wettbewerb_einwilligung_aller`).**
* **Die Stimme des verletzenden Gesellschafters ändert den Beschluss über die Geltendmachung nie (`OGGesellschafterpflichtenAllaussagen.geltendmachung_verletzer_stimme_egal`).**
* **Verjährung: Fünfjahresfrist unabhängig von der Kenntnis (`OGGesellschafterpflichtenAllaussagen.verjaehrung_langfrist_ohne_kenntnis`, `OGGesellschafterpflichtenAllaussagen.verjaehrung_kenntnis_nie_spaeter`).**

**Annahmen:** „Unmittelbar“ (§ 110 Abs 1) führt `OGGesellschafterpflichten` als `Bool`, nicht als Wertung; Befund 1 gilt unter dieser Annahme. Das Verbot und die Einwilligung rechnen mit „Einwilligung“ (Abs 2), das Modell führt die Einwilligung aller als Tatsache. Wie in `OGGesellschafterpflichten`: Beträge in Cent, Zinssatz in Basispunkten je Jahr, 365 Tage je Jahr, abgerundet; die Verjährungsfrist rechnet mit dem Fristende des Zivilrechts
(`Fristfunktion.zivilrecht`). Die Sätze zur Verjährung gelten für beliebige gültige Daten ab 2000, soweit sie das Datum betreffen (`kurzfrist_laenge`, `langfrist_laenge`).

## Mutationstest

Geprüft am 21. Dezember 2026 mit `tools/mutiere.py` an `OGGesellschafterpflichten.lean` mit diesem Modul als Satzdatei: 66 Mutanten, 54 gültig, 52 getötet, 2 überlebt, 12 ungültig (gegenüber 49 Kills und 5 Überlebenden allein mit den Beispielsätzen der Definitionsdatei: dieses Modul tötet drei Mutanten der Zinsrechnung zusätzlich, die `verzugszinsen_*`-Sätze brechen). Die übrigen Sätze dieses Moduls brechen keinen Mutanten, den die Beispielsätze nicht schon brechen. Die beiden Überlebenden sind gleichwertig: vertauschte Argumente einer Kleene-Verknüpfung (`verlustersatz`: `Wertung.oder`; `pflichtenErfuellt`: `Wertung.und`). Definitionen ohne gültigen Werkzeug-Mutanten: `aufwendungsersatz`, `vorschuss`, `Verzug.zinsbeginn`, `fristAbgelaufen` (nicht von Hand ergänzt).

## Nicht modelliert

* Keine Stellen: Das Modul bildet keine Normstellen eigens ab (keine `@key`), es beweist Eigenschaften der Definitionen in `OGGesellschafterpflichten`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 110 bis 113 UGB (Allaussagen) | `zinsen_teilung`, `wettbewerb_einwilligung_aller`, `geltendmachung_verletzer_stimme_egal`, `verjaehrung_langfrist_ohne_kenntnis`

namespace AustrianLawLean.UGB.OGGesellschafterpflichtenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.UGB.OGGesellschafterpflichten
open AustrianLawLean.UGB.OGBeschlussfassung (Stimmberechtigter)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## § 110: Ersatz, Vorschuss -/

/-- `Anspruch` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Anspruch.offen` (Schnittstelle `Verfeinerbar`). -/
instance : Verfeinerbar Anspruch := Verfeinerbar.flach Anspruch.offen

/-- Ausgewiesen (entfaltet `anspruchAus`): Der Anspruch besteht in Höhe `c` genau dann, wenn die Wertung `ja` ist und `c` der Betrag. -/
theorem anspruchAus_besteht_gdw (w : Wertung) (b c : Nat) : anspruchAus w b = .besteht c ↔ w = .ja ∧ c = b := by
  cases w <;> simp [anspruchAus, eq_comm]

/-- **Verluste durch unmittelbare Verursachung geben den Anspruch, gleich wie die Wertung zu den untrennbaren Gefahren ausgeht** (§ 110 Abs 1, ‚feststehend schlägt offen‘). -/
theorem verlustersatz_unmittelbar (b : Nat) (g : Wertung) : verlustersatz b true g = .besteht b := by
  cases g <;> rfl

/-- **Der Verlustersatz besteht genau dann, wenn die Verluste unmittelbar durch die Geschäftsführung entstanden sind oder die Gefahr untrennbar verbunden ist** (`ja`); er besteht
    in Höhe des Verlusts und in keiner anderen. -/
theorem verlustersatz_besteht_gdw (b c : Nat) (u : Bool) (g : Wertung) :
    verlustersatz b u g = .besteht c ↔ (u = true ∨ g = .ja) ∧ c = b := by
  cases u <;> cases g <;> simp [verlustersatz, anspruchAus, Wertung.oder, Wertung.ofBool, eq_comm]

/-- Ausgewiesen (entfaltet `verlustersatz`): Weder unmittelbare Verursachung noch untrennbare Gefahr (feststehend): die Vorschrift gibt den Anspruch nicht (`nichtErfasst`, nicht ‚kein Anspruch‘), für jeden Betrag. -/
theorem verlustersatz_keine_voraussetzung (b : Nat) : verlustersatz b false .nein = .nichtErfasst := rfl

/-- **Monotonie (§ 110 Abs 1, Aufwendungen):** Entscheidet man die offene Wertung „erforderlich halten darf“, verfeinert sich der Anspruch. -/
theorem aufwendungsersatz_monoton (b : Nat) : Monoton (fun w => aufwendungsersatz b w) := by
  intro a a' h
  cases a <;> cases a' <;>
    simp_all [Verfeinerbar.Verfeinert, Wertung.Verfeinert, aufwendungsersatz, anspruchAus]

/-- **Monotonie (§ 110 Abs 1, Verluste):** Entscheidet man die offene Wertung zur untrennbaren Gefahr, verfeinert sich der Anspruch. -/
theorem verlustersatz_monoton (b : Nat) (u : Bool) : Monoton (fun w => verlustersatz b u w) := by
  intro a a' h
  cases u <;> cases a <;> cases a' <;>
    simp_all [Verfeinerbar.Verfeinert, Wertung.Verfeinert, verlustersatz, anspruchAus, Wertung.oder, Wertung.ofBool]

/-- **Monotonie (§ 110 Abs 3):** Entscheidet man die offene Wertung „nötig“, verfeinert sich der Anspruch auf Vorschuss. -/
theorem vorschuss_monoton (b : Nat) : Monoton (fun w => vorschuss b w) := by
  intro a a' h
  cases a <;> cases a' <;>
    simp_all [Verfeinerbar.Verfeinert, Wertung.Verfeinert, vorschuss, anspruchAus]

example : aufwendungsersatz 5000 .offen = .offen ∧ aufwendungsersatz 5000 .ja = .besteht 5000 ∧
    verlustersatz 900 true .offen = .besteht 900 ∧ verlustersatz 900 false .nein = .nichtErfasst := by decide

/-! ## §§ 110 Abs 2 und 111 Abs 1: Zinsen -/

/-- **Monotonie der Zinsen:** Mehr Kapital, ein höherer Satz und mehr Tage geben nie weniger Zinsen. -/
theorem og_zinsen_mono (k k' b b' t t' : Nat) (hk : k ≤ k') (hb : b ≤ b') (ht : t ≤ t') :
    zinsen k b t ≤ zinsen k' b' t' := by
  unfold zinsen
  exact Nat.div_le_div_right (Nat.mul_le_mul (Nat.mul_le_mul hk hb) ht)

/-- Keine Tage, kein Kapital oder kein Satz: keine Zinsen. -/
theorem zinsen_null (k b t : Nat) : zinsen 0 b t = 0 ∧ zinsen k 0 t = 0 ∧ zinsen k b 0 = 0 := by
  simp [zinsen]

/-- **Ein volles Jahr (365 Tage) ergibt Kapital mal Satz durch 10 000** (abgerundet): Der Zinssatz in Basispunkten je Jahr ist das, was ein Jahr kostet. -/
theorem zinsen_ein_jahr (k b : Nat) : zinsen k b 365 = k * b / 10000 := by
  unfold zinsen
  exact Nat.mul_div_mul_right (k * b) 10000 (by decide)

/-- **Bei höchstens 100 % und höchstens 365 Tagen sind die Zinsen nie höher als das Kapital.** -/
theorem zinsen_hoechstens_kapital (k b t : Nat) (hb : b ≤ 10000) (ht : t ≤ 365) : zinsen k b t ≤ k := by
  unfold zinsen
  apply Nat.div_le_of_le_mul
  calc k * b * t ≤ k * 10000 * 365 := Nat.mul_le_mul (Nat.mul_le_mul_left k hb) ht
    _ = (10000 * 365) * k := by ac_rfl

/-- **Teilung des Zeitraums:** Rechnet man die Zinsen für zwei aufeinanderfolgende Zeiträume getrennt (jeder Teil rundet für sich ab), ist die Summe nie größer als die Zinsen für den ganzen Zeitraum
    und höchstens um einen Cent kleiner. Beispiel: 1 Tag und 1 Tag zu 4 % aus 100 000 Cent geben 10 + 10 Cent, zwei Tage am Stück 21 Cent. Lesart: Das Gesetz nennt keine Rundung. -/
theorem zinsen_teilung (k b t₁ t₂ : Nat) :
    zinsen k b t₁ + zinsen k b t₂ ≤ zinsen k b (t₁ + t₂) ∧
    zinsen k b (t₁ + t₂) ≤ zinsen k b t₁ + zinsen k b t₂ + 1 := by
  unfold zinsen
  rw [Nat.mul_add]
  generalize k * b * t₁ = x
  generalize k * b * t₂ = y
  omega

example : zinsen 100000 400 1 = 10 ∧ zinsen 100000 400 2 = 21 ∧ zinsen 100000 400 (1 + 1) = 21 := by decide

/-- **Zinstage über einen Zwischentermin sind additiv:** Liegt `b` zwischen `a` und `c`, sind es von `a` bis `c` so viele Tage wie von `a` bis `b` plus von `b` bis `c`. -/
theorem zinstage_additiv (a b c : Datum) (h1 : Datum.toTag a ≤ Datum.toTag b) (h2 : Datum.toTag b ≤ Datum.toTag c) :
    zinstage a c = zinstage a b + zinstage b c := by
  unfold zinstage
  omega

/-- **Zahlt der Gesellschafter nicht nach dem Tag, ab dem die Zinsen laufen, fallen 0 Tage an (und damit nach `zinsen_null` keine Zinsen)** (der Beginn zählt als erster Zinstag, der Zahltag nicht mehr). -/
theorem zinstage_null (beginn zahltag : Datum) (h : Datum.toTag zahltag ≤ Datum.toTag beginn) : zinstage beginn zahltag = 0 := by
  unfold zinstage
  omega

/-- **Ein späterer Beginn gibt nie mehr Zinsen** (§ 111 Abs 1: von dem Tag an, an dem die Zahlung hätte geschehen sollen): Wer später fällig war, schuldet bis zum selben Zahltag nicht mehr. -/
theorem verzugszinsen_beginn_spaeter (v w : Verzug) (betrag bp : Nat) (zahltag : Datum)
    (h : Datum.toTag v.zinsbeginn ≤ Datum.toTag w.zinsbeginn) :
    verzugszinsen w betrag bp zahltag ≤ verzugszinsen v betrag bp zahltag := by
  unfold verzugszinsen
  apply og_zinsen_mono _ _ _ _ _ _ (Nat.le_refl _) (Nat.le_refl _)
  unfold zinstage
  omega

/-- Ausgewiesen (entfaltet beide Definitionen): Die Zinsen des § 111 Abs 1 bei verspäteter Einlage und die Zinsen auf eine Aufwendung nach § 110 Abs 2 rechnen mit derselben Formel,
    wenn man den Fälligkeitstag als Tag der Aufwendung nimmt. -/
theorem verzugszinsen_wie_aufwendung (soll zahltag : Datum) (betrag bp : Nat) :
    verzugszinsen (.einlage soll) betrag bp zahltag = zinsenAufAufwendung betrag bp soll zahltag := rfl

/-- Ausgewiesen (entfaltet `verzugszinsen`): Die drei Fälle des § 111 Abs 1 unterscheiden sich nur im Tag, an dem die Zinsen zu laufen beginnen. -/
theorem verzugszinsen_nur_beginn (v w : Verzug) (betrag bp : Nat) (zahltag : Datum) (h : v.zinsbeginn = w.zinsbeginn) :
    verzugszinsen v betrag bp zahltag = verzugszinsen w betrag bp zahltag := by
  unfold verzugszinsen
  rw [h]

example : zinstage ⟨2026, 3, 1⟩ ⟨2026, 3, 11⟩ = zinstage ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ + zinstage ⟨2026, 3, 5⟩ ⟨2026, 3, 11⟩ := by decide +kernel

example : zinsen 1000000 365 365 = 1000000 * 365 / 10000 ∧ zinsen 100000 10000 365 = 100000 ∧
    verzugszinsen (.einlage ⟨2026, 3, 5⟩) 365000 1000 ⟨2026, 3, 11⟩ ≤ verzugszinsen (.einlage ⟨2026, 3, 1⟩) 365000 1000 ⟨2026, 3, 11⟩ := by
  decide +kernel

/-! ## § 112: Pflichten, Gleichbehandlung, Wettbewerbsverbot -/

/-- **Die Pflicht des Abs 1 Satz 1 ist genau dann erfüllt (`ja`), wenn alle drei Teile erfüllt sind.** (ausgewiesen: entfaltet die Definition). -/
theorem pflichten_ja_gdw (a b c : Wertung) : pflichtenErfuellt ⟨a, b, c⟩ = .ja ↔ a = .ja ∧ b = .ja ∧ c = .ja := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Die Pflicht ist verletzt (`nein`), sobald ein Teil feststeht verletzt ist, auch wenn die anderen offen sind** (‚feststehend schlägt offen‘); sonst nicht. (ausgewiesen: entfaltet die Definition). -/
theorem pflichten_nein_gdw (a b c : Wertung) : pflichtenErfuellt ⟨a, b, c⟩ = .nein ↔ a = .nein ∨ b = .nein ∨ c = .nein := by
  cases a <;> cases b <;> cases c <;> decide

/-- Offen bleibt das Ergebnis genau dann, wenn kein Teil feststeht verletzt ist und nicht alle erfüllt sind. (ausgewiesen: entfaltet die Definition). -/
theorem pflichten_offen_gdw (a b c : Wertung) :
    pflichtenErfuellt ⟨a, b, c⟩ = .offen ↔ (a ≠ .nein ∧ b ≠ .nein ∧ c ≠ .nein) ∧ (a = .offen ∨ b = .offen ∨ c = .offen) := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Gleichbehandlung (Satz 2):** Gewahrt (`ja`) ist sie genau dann, wenn gleich behandelt wurde, gleich wie die Voraussetzungen zu beurteilen sind. (ausgewiesen: entfaltet die Definition). -/
theorem gleichbehandlung_ja_gdw (v : Wertung) (g : Bool) : gleichbehandlungGewahrt v g = .ja ↔ g = true := by
  cases v <;> cases g <;> decide

/-- Verletzt (`nein`) ist die Gleichbehandlung genau dann, wenn ungleich behandelt wurde und die Voraussetzungen feststehend gleich waren; bei ungleichen oder offenen Voraussetzungen
    sagt der Satz nichts (`offen`, **Lesart**, siehe Spannungen in `OGGesellschafterpflichten`). (ausgewiesen: entfaltet die Definition). -/
theorem gleichbehandlung_nein_gdw (v : Wertung) (g : Bool) : gleichbehandlungGewahrt v g = .nein ↔ g = false ∧ v = .ja := by
  cases v <;> cases g <;> decide

/-- **Für Geschäfte im Geschäftszweig entscheidet allein die Einwilligung aller**; die Fiktion des Abs 3 gilt dort nicht (gleich was bekannt oder bedungen war). (ausgewiesen: entfaltet die Definition). -/
theorem einwilligung_geschaeftszweig (e : Einwilligung) : einwilligungErteilt .geschaeftImGeschaeftszweig e = e.erteiltVonAllen := by
  simp [einwilligungErteilt]

/-- **Bei der Teilnahme als unbeschränkt haftender Gesellschafter** gilt die Einwilligung als erteilt, wenn alle eingewilligt haben oder die Teilnahme bei Eingehung bekannt war und die
    Aufgabe nicht ausdrücklich bedungen wurde (Abs 3). (ausgewiesen: entfaltet die Definition). -/
theorem einwilligung_teilnahme (e : Einwilligung) :
    einwilligungErteilt (.teilnahmeAnGleichartigerGesellschaft true) e = true ↔
      e.erteiltVonAllen = true ∨ (e.bekanntBeiEingehung = true ∧ e.aufgabeAusdruecklichBedungen = false) := by
  simp [einwilligungErteilt]

/-- **Die Fiktion des Abs 3 wirkt nur bei der Teilnahme als unbeschränkt haftender Gesellschafter:** Für jede andere Handlung (Geschäft im Geschäftszweig, Teilnahme ohne unbeschränkte Haftung, sonstige) entscheidet allein die Einwilligung aller.
    **Lesart** des Wortlauts („Teilnahme an einer anderen Gesellschaft“), ohne Rechtssatz zu § 112 Abs 3. (ausgewiesen: entfaltet die Definition). -/
theorem einwilligung_fiktion_nur_teilnahme (h : Handlung) (e : Einwilligung) (hh : h ≠ .teilnahmeAnGleichartigerGesellschaft true) :
    einwilligungErteilt h e = e.erteiltVonAllen := by
  cases h with
  | geschaeftImGeschaeftszweig => simp [einwilligungErteilt]
  | sonstige => simp [einwilligungErteilt]
  | teilnahmeAnGleichartigerGesellschaft b => cases b <;> simp_all [einwilligungErteilt]

/-- **Beispiel zur Fiktion (ein Fall, kein Allsatz):** Ohne Einwilligung ist das Geschäft im Geschäftszweig verboten, die Teilnahme dagegen erlaubt, wenn sie bekannt war und
    die Aufgabe nicht bedungen wurde. -/
theorem fiktion_nur_teilnahme (e : Einwilligung) (h1 : e.erteiltVonAllen = false) (h2 : e.bekanntBeiEingehung = true) (h3 : e.aufgabeAusdruecklichBedungen = false) :
    wettbewerbsverbot .geschaeftImGeschaeftszweig e = .verboten ∧
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft true) e = .durchEinwilligungErlaubt := by
  simp [wettbewerbsverbot, einwilligungErteilt, h1, h2, h3]

/-- **Verboten ist eine Handlung genau dann, wenn Abs 2 sie erfasst und keine Einwilligung vorliegt.** Was Abs 2 nicht erfasst (Teilnahme ohne unbeschränkte Haftung, sonstige Handlungen),
    ist nie `verboten`, sondern `nichtErfasst`. -/
theorem wettbewerb_verboten_gdw (h : Handlung) (e : Einwilligung) :
    wettbewerbsverbot h e = .verboten ↔
      (h = .geschaeftImGeschaeftszweig ∨ h = .teilnahmeAnGleichartigerGesellschaft true) ∧ einwilligungErteilt h e = false := by
  cases h with
  | geschaeftImGeschaeftszweig => simp [wettbewerbsverbot]
  | sonstige => simp [wettbewerbsverbot]
  | teilnahmeAnGleichartigerGesellschaft b => cases b <;> simp [wettbewerbsverbot]

/-- **Haben alle anderen Gesellschafter eingewilligt, ist keine Handlung verboten.** -/
theorem wettbewerb_einwilligung_aller (h : Handlung) (e : Einwilligung) (he : e.erteiltVonAllen = true) :
    wettbewerbsverbot h e ≠ .verboten := by
  rw [Ne, wettbewerb_verboten_gdw]
  simp [einwilligungErteilt, he]

example : wettbewerbsverbot .geschaeftImGeschaeftszweig ⟨false, true, false⟩ = .verboten ∧
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft true) ⟨false, true, false⟩ = .durchEinwilligungErlaubt ∧
    wettbewerbsverbot .sonstige ⟨false, false, false⟩ = .nichtErfasst ∧
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft true) ⟨true, false, true⟩ ≠ .verboten := by decide

example : pflichtenErfuellt ⟨.offen, .nein, .offen⟩ = .nein ∧ pflichtenErfuellt ⟨.ja, .ja, .ja⟩ = .ja ∧ pflichtenErfuellt ⟨.ja, .offen, .ja⟩ = .offen ∧
    gleichbehandlungGewahrt .offen true = .ja ∧ gleichbehandlungGewahrt .ja false = .nein := by decide

/-! ## § 113: Folgen, Beschluss, Verjährung -/

/-- **Die Wahl nach Abs 1 besteht genau bei einer Verletzung und umfasst dann genau zwei Möglichkeiten.** -/
theorem wahlmoeglichkeiten_bei_verletzung (verletzt : Bool) :
    (wahlmoeglichkeiten verletzt).isSome = verletzt ∧ ∀ l, wahlmoeglichkeiten verletzt = some l → l.length = 2 := by
  cases verletzt <;> simp [wahlmoeglichkeiten]

/-- **Die beiden Folgen des Eintrittsrechts sind verschieden:** Eigene und fremde Rechnung führen zu verschiedenen Folgen. (ausgewiesen: entfaltet die Definition). -/
theorem eintrittsfolge_injektiv (r s : Rechnung) (h : eintrittsfolge r = eintrittsfolge s) : r = s := by
  cases r <;> cases s <;> simp_all [eintrittsfolge]

/-- **Die Stimme des verletzenden Gesellschafters ändert den Beschluss über die Geltendmachung nie** (Abs 2: ‚die übrigen Gesellschafter beschließen‘): Ersetzt man sein Votum, seine Beteiligung
    oder seine Kapitalbeteiligung durch beliebige andere, bleibt das Ergebnis gleich. -/
theorem geltendmachung_verletzer_stimme_egal (m : Bool) (alle : List (Nat × Stimmberechtigter)) (v : Nat)
    (f : Stimmberechtigter → Stimmberechtigter) :
    geltendmachungBeschlossen m (alle.map (fun g => if g.1 = v then (g.1, f g.2) else g)) v = geltendmachungBeschlossen m alle v := by
  unfold geltendmachungBeschlossen
  congr 1
  induction alle with
  | nil => rfl
  | cons g rest ih =>
    by_cases h : g.1 = v
    · have hb : (g.1 != v) = false := by simp [h]
      simp [List.filter, h, ih]
    · have hb : (g.1 != v) = true := by simpa using h
      simp [List.filter, h, hb, ih]

/-- **Bleiben nach Ausschluss des Verletzers keine Gesellschafter, steht nichts fest** (`offen`, nicht ‚einstimmig‘ und nicht ‚abgelehnt‘). -/
theorem geltendmachung_nur_verletzer_offen (m : Bool) (alle : List (Nat × Stimmberechtigter)) (v : Nat) (h : ∀ g ∈ alle, g.1 = v) :
    geltendmachungBeschlossen m alle v = .offen := by
  unfold geltendmachungBeschlossen
  have : alle.filter (fun g => g.1 != v) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro g hg
    simp [h g hg]
  rw [this]
  simp [OGBeschlussfassung.beschlussGefasst]

example : geltendmachungBeschlossen false [(1, ⟨true, 1, .dagegen⟩), (2, ⟨true, 1, .dafuer⟩)] 1 =
    geltendmachungBeschlossen false [(1, ⟨true, 1, .dafuer⟩), (2, ⟨true, 1, .dafuer⟩)] 1 := by decide

/-- Ausgewiesen (Hilfssatz): Ist eine Frist zu einem Tag `ja` rechtzeitig, dann auch zu jedem früheren Tag; `nein` bleibt bei einem späteren Tag `nein`. -/
theorem ende_rechtzeitig_mono (e : Ende) (t t' : Nat) (h : t ≤ t') :
    (e.rechtzeitig t' = .ja → e.rechtzeitig t = .ja) ∧ (e.rechtzeitig t = .nein → e.rechtzeitig t' = .nein) := by
  cases e with
  | am s =>
    simp only [Ende.rechtzeitig, Wertung.ofBool]
    refine ⟨fun hh => ?_, fun hh => ?_⟩
    · by_cases h1 : t' ≤ s
      · have h2 : t ≤ s := by omega
        simp [h2]
      · simp [h1] at hh
    · by_cases h1 : t ≤ s
      · simp [h1] at hh
      · have h2 : ¬ t' ≤ s := by omega
        simp [h2]
  | offen f s =>
    simp only [Ende.rechtzeitig]
    refine ⟨fun hh => ?_, fun hh => ?_⟩
    · by_cases h1 : t' ≤ f
      · have h2 : t ≤ f := by omega
        simp [h2]
      · by_cases h3 : s < t'
        · simp [h1, h3] at hh
        · simp [h1, h3] at hh
    · by_cases h1 : t ≤ f
      · simp [h1] at hh
      · by_cases h3 : s < t
        · have h4 : ¬ t' ≤ f := by omega
          have h5 : s < t' := Nat.lt_of_lt_of_le h3 h
          simp [h4, h5]
        · simp [h1, h3] at hh

/-- **Die Verjährungsfrist läuft nie vor dem rechnerischen Ende ab:** Bis einschließlich zum rechnerischen Ende (vor jeder Verschiebung auf einen Werktag) ist die Frist nicht abgelaufen
    (`nein`), für jedes Datum (die Definition `verjaehrungsende` rechnet mit offener Notifikation des Karfreitags; am Karfreitag selbst bleibt das Ende dort `offen`). -/
theorem fristAbgelaufen_nein_bis_rechnerisch (rechnerisch tag : Datum) (h : Datum.toTag tag ≤ Datum.toTag rechnerisch) :
    fristAbgelaufen rechnerisch tag = .nein := by
  have h1 : Datum.toTag rechnerisch ≤ (verjaehrungsende rechnerisch).frueh :=
    Fristende.ende_frueh_nie_frueher Fristende.Regel.zivilrecht (Fristende.argKalender .offen) (Datum.toTag rechnerisch)
  have h2 := AustrianLawLean.Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh (verjaehrungsende rechnerisch) (Datum.toTag tag) (Nat.le_trans h h1)
  unfold fristAbgelaufen
  rw [h2]
  rfl

/-- **Ist die Frist einmal abgelaufen, bleibt sie es:** `ja` zu einem Tag gilt auch zu jedem späteren. -/
theorem fristAbgelaufen_mono (rechnerisch tag tag' : Datum) (h : Datum.toTag tag ≤ Datum.toTag tag')
    (hja : fristAbgelaufen rechnerisch tag = .ja) : fristAbgelaufen rechnerisch tag' = .ja := by
  unfold fristAbgelaufen at *
  have := (ende_rechtzeitig_mono (verjaehrungsende rechnerisch) _ _ h).2
  cases hr : (verjaehrungsende rechnerisch).rechtzeitig (Datum.toTag tag) <;> simp_all [Wertung.nicht]

/-- Ausgewiesen (Hilfssatz): `oder` ist genau dann `ja`, wenn eine Seite `ja` ist. -/
theorem oder_ja_gdw (a b : Wertung) : Wertung.oder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

/-- **Die Fünfjahresfrist gilt „ohne Rücksicht auf diese Kenntnis“:** Ist sie abgelaufen, ist der Anspruch nach § 113 Abs 3 verjährt, gleich ob und wann die übrigen Gesellschafter Kenntnis erlangt haben. -/
theorem verjaehrung_langfrist_ohne_kenntnis (entstehung : Datum) (kenntnis : Option Datum) (tag : Datum)
    (h : fristAbgelaufen (langfristEnde entstehung) tag = .ja) :
    verjaehrungNachP113 .nachParagraph113 entstehung kenntnis tag = some .ja := by
  cases kenntnis <;> simp [verjaehrungNachP113, h, Wertung.oder]

/-- **Eine bekannte Kenntnis kann die Verjährung nur früher herbeiführen, nie später:** Ist der Anspruch ohne Kenntnis verjährt, ist er es auch mit jeder Kenntnis. -/
theorem verjaehrung_kenntnis_nie_spaeter (entstehung : Datum) (k tag : Datum)
    (h : verjaehrungNachP113 .nachParagraph113 entstehung none tag = some .ja) :
    verjaehrungNachP113 .nachParagraph113 entstehung (some k) tag = some .ja := by
  simp only [verjaehrungNachP113, Option.some.injEq] at *
  rw [oder_ja_gdw] at *
  rcases h with h | h
  · exact Or.inl h
  · exact absurd h (by decide)

/-- **Ist ein Anspruch verjährt (`ja`), bleibt er es an jedem späteren Tag.** -/
theorem verjaehrung_mono (entstehung : Datum) (kenntnis : Option Datum) (tag tag' : Datum)
    (h : Datum.toTag tag ≤ Datum.toTag tag')
    (hja : verjaehrungNachP113 .nachParagraph113 entstehung kenntnis tag = some .ja) :
    verjaehrungNachP113 .nachParagraph113 entstehung kenntnis tag' = some .ja := by
  cases kenntnis with
  | none =>
    simp only [verjaehrungNachP113, Option.some.injEq] at *
    rw [oder_ja_gdw] at *
    rcases hja with hja | hja
    · exact Or.inl (fristAbgelaufen_mono _ _ _ h hja)
    · exact absurd hja (by decide)
  | some k =>
    simp only [verjaehrungNachP113, Option.some.injEq] at *
    rw [oder_ja_gdw] at *
    rcases hja with hja | hja
    · exact Or.inl (fristAbgelaufen_mono _ _ _ h hja)
    · exact Or.inr (fristAbgelaufen_mono _ _ _ h hja)

/-- **Die Dreimonatsfrist ist 89 bis 92 Tage lang** (für jedes gültige Datum ab 2000): Das rechnerische Ende liegt mindestens 89 und höchstens 92 Tage nach dem Tag der Kenntnis. -/
theorem kurzfrist_laenge (k : Datum) (hk : k.gueltig = true) (h2000 : 2000 ≤ k.jahr) :
    Datum.toTag k + 89 ≤ Datum.toTag (kurzfristEnde k) ∧ Datum.toTag (kurzfristEnde k) ≤ Datum.toTag k + 92 := by
  unfold kurzfristEnde
  have := Datum.monate_laenge k 3 hk h2000
  simpa [Datum.monateUntergrenze, Datum.monateObergrenze, Datum.monateUntergrenzeRest, Datum.monateObergrenzeRest] using this

/-- **Die Fünfjahresfrist ist 1 825 bis 1 827 Tage lang** (für jedes gültige Datum ab 2000). -/
theorem langfrist_laenge (e : Datum) (he : e.gueltig = true) (h2000 : 2000 ≤ e.jahr) :
    Datum.toTag e + 1825 ≤ Datum.toTag (langfristEnde e) ∧ Datum.toTag (langfristEnde e) ≤ Datum.toTag e + 1827 := by
  unfold langfristEnde
  have := Datum.jahre_laenge e 5 he h2000 (by omega)
  simpa [Datum.jahreUntergrenze, Datum.jahreObergrenze] using this

example : fristAbgelaufen ⟨2026, 4, 15⟩ ⟨2026, 4, 15⟩ = .nein ∧ fristAbgelaufen ⟨2026, 4, 15⟩ ⟨2026, 4, 16⟩ = .ja ∧
    fristAbgelaufen ⟨2026, 4, 15⟩ ⟨2026, 4, 20⟩ = .ja ∧
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 3, 1⟩ (some ⟨2031, 2, 1⟩) ⟨2031, 3, 4⟩ = some .ja ∧
    Datum.toTag (kurzfristEnde ⟨2026, 1, 15⟩) = Datum.toTag ⟨2026, 1, 15⟩ + 90 ∧
    Datum.toTag (langfristEnde ⟨2026, 3, 1⟩) = Datum.toTag ⟨2026, 3, 1⟩ + 1826 := by decide +kernel

end AustrianLawLean.UGB.OGGesellschafterpflichtenAllaussagen
