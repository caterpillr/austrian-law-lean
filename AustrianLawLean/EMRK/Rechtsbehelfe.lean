import AustrianLawLean.EMRK.Garantien

/-!
# Rechtsbehelfe: wirksame Beschwerde (Art 13 EMRK), Rechtsmittel in Strafsachen (Art 2 des 7. ZP), Entschädigung bei Fehlurteilen (Art 3 des 7. ZP)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 13 (`NOR12016944`), § 0 (`NOR40233921`). 7. Zusatzprotokoll (BGBl. Nr. 628/1988, Gesetzesnummer 10000970): Art 2 (`NOR12016966`), Art 3 (`NOR12016967`), § 0 (`NOR11000973`, Verfassungsbestimmung). Keine kundgemachte künftige Fassung.
**Rang:** Die EMRK ist nach ihrem § 0 mit Verfassungsrang ausgestattet; das 7. ZP trägt im RIS-Kopf die Angabe „Verfassungsbestimmung“. Im § 0 der EMRK steht kein Vorbehalt Österreichs zu Art 13.

Zitate:
* **Art 13 EMRK:** „Sind die in der vorliegenden Konvention festgelegten Rechte und Freiheiten verletzt worden, so hat der Verletzte das Recht, eine wirksame Beschwerde bei einer nationalen Instanz einzulegen, selbst wenn die Verletzung von Personen begangen worden ist, die in amtlicher Eigenschaft gehandelt haben.“
* **Art 2 Abs 1 des 7. ZP:** „Wer von einem Gericht wegen einer strafbaren Handlung verurteilt worden ist, hat das Recht, das Urteil von einem übergeordneten Gericht nachprüfen zu lassen. Die Ausübung dieses Rechts, einschließlich der Gründe, aus denen es ausgeübt werden kann, richtet sich nach dem Gesetz.“
* **Art 2 Abs 2 des 7. ZP:** „Ausnahmen von diesem Recht sind für strafbare Handlungen geringfügiger Art, wie sie durch Gesetz näher bestimmt sind, oder in Fällen möglich, in denen das Verfahren gegen eine Person in erster Instanz vor dem obersten Gericht stattgefunden hat oder in denen sie nach einem gegen ihren Freispruch eingelegten Rechtsmittel verurteilt worden ist.“
* **Art 3 des 7. ZP:** „Ist jemand wegen einer strafbaren Handlung rechtskräftig verurteilt und ist das Urteil später aufgehoben oder der Verurteilte begnadigt worden, weil eine neue oder eine neu bekannt gewordene Tatsache schlüssig beweist, daß ein Fehlurteil vorlag, so ist derjenige, der auf Grund eines solchen Urteils eine Strafe verbüßt hat, entsprechend dem Gesetz oder der Übung des betreffenden Staates zu entschädigen, sofern nicht nachgewiesen wird, daß das nicht rechtzeitige Bekanntwerden der betreffenden Tatsache ganz oder teilweise ihm zuzuschreiben ist.“
* **Erklärung Österreichs (§ 0 des 7. ZP, Nr. 1):** „Als übergeordnete Gerichte im Sinne des Art. 2 Abs. 1 sind auch der Verwaltungsgerichtshof und der Verfassungsgerichtshof anzusehen.“

## Rechtsprechung

* **VfGH G1743/2023 ua** (28. 2. 2024, ECLI:AT:VFGH:2024:G1743.2023): „Dem Recht auf eine (faktisch und rechtlich) wirksame Beschwerde gem Art6 iVm Art13 EMRK kann entweder durch verfahrensbeschleunigende oder durch nachfolgende Rechtsbehelfe Rechnung getragen werden“. Das Modell: Die Wirksamkeit hat zwei Wertungen, faktisch und rechtlich (`Beschwerde13`).
* **VfGH G235/2015** (2. 7. 2016, ECLI:AT:VFGH:2016:G235.2015, RIS-Rechtssatz): „Art3 7. ZPEMRK gewährleistet ein Recht auf Entschädigung lediglich bei Fehlurteilen und ist daher auf Fälle von Haft, die sich im Nachhinein wegen eines Freispruches als ungerechtfertigt erweisen, ebenfalls nicht anwendbar.“
* Die Rechtsprechung des EGMR zu Art 13 (vertretbare Behauptung der Verletzung, Anforderungen an die Wirksamkeit, Verhältnis zu Art 6 und 35), zu Art 2 des 7. ZP (Umfang der Nachprüfung, Tatfragen) und zu Art 3 des 7. ZP (Begriff des Fehlurteils) ist hier **nicht geprüft**. Zur Gültigkeit der Erklärung Österreichs zu Art 2 Abs 1 des 7. ZP gibt es in den gelesenen Entscheidungen keine Aussage (anders als zur Erklärung zu Art 4, siehe `EMRK.Doppelbestrafung`).

## Modell

* **Art 13** (`Beschwerde13`): Die Konventionsverletzung (Voraussetzung), eine Beschwerde bei einer nationalen Instanz, faktisch und rechtlich wirksam. Wie `EMRK.FairesVerfahren` ist das ein Katalog von Wertungen (`EMRK.Garantien`). Der Zusatz „selbst wenn … in amtlicher Eigenschaft gehandelt haben“ nimmt nichts aus: Es gibt kein Feld dafür (`amtliche_eigenschaft_unerheblich`).
* **Art 2 des 7. ZP** (`Nachpruefung`): Verurteilung durch ein Gericht; Nachprüfung durch ein übergeordnetes Gericht (nach der Erklärung Österreichs auch VwGH und VfGH, Lesart des Modells: der Aufrufer wertet das Feld mit `ja`); die drei Ausnahmen des Abs 2 als Wertungen.
* **Art 3 des 7. ZP** (`Entschaedigung`): Fünf Voraussetzungen; der Ausschluss („sofern nicht nachgewiesen wird …“) als Wertung `zuzuschreibenNachgewiesen`.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Die Voreinstellung jeder Wertung ist `offen`.** Ob eine Beschwerde „wirksam“ ist, ob eine Straftat „geringfügig“ im Sinne des Gesetzes ist, ob ein Fehlurteil „schlüssig bewiesen“ ist, wertet der Aufrufer oder das Gericht.
* **Art 13: `gewahrt` heißt nur: Verletzung `ja`, nationale Instanz, faktische und rechtliche Wirksamkeit `ja`** (`beschwerde_gewahrt_iff`); ein feststehendes `nein` bei der Verletzung ergibt `nichtBetroffen`; ein feststehender Mangel (`nein` bei Instanz oder Wirksamkeit) schlägt jedes `offen` (`beschwerde_mangel_schlaegt_offen`).
* **Art 2 des 7. ZP:** `gewahrt` (Nachprüfung `ja`) oder `ausgenommen` (eine Ausnahme `ja`) heißt nur: Art 2 ist nicht verletzt; **`offen` ist nie „gewahrt“** (`nachpruefung_offen_nie_gewahrt`).
* **Art 3 des 7. ZP:** `anspruch` nur, wenn alle fünf Voraussetzungen stehen (`anspruch_iff`); `keinAnspruch` bei feststehend fehlender Voraussetzung (schlägt Offen: `fehlende_voraussetzung_schlaegt_offen`); `offen` ist nie `anspruch`. Die Höhe („entsprechend dem Gesetz oder der Übung“) ist nicht modelliert.

## Befunde

* **Die Haft nach Freispruch ist kein Fehlurteil im Sinne des Art 3 (`haft_nach_freispruch_kein_anspruch`):** Wer nie verurteilt wurde (`nein`), hat keinen Anspruch nach Art 3 des 7. ZP (VfGH G235/2015); der Anspruch aus Art 5 Abs 5 EMRK besteht davon unabhängig (`PersFrBVG.Genugtuung`).
* **Eine Ausnahme nach Abs 2 genügt für Art 2 (`nachpruefung_ausnahme`):** Wer in erster Instanz vor dem obersten Gericht verurteilt wurde, hat kein Recht auf Nachprüfung; Ausnahmen sind „möglich“ (Wortlaut: nicht zwingend), das Modell nimmt die Ausnahme, wenn das Gesetz sie vorsieht (der Aufrufer wertet das).
* **Art 13 hat keine Frist und keine Instanz im Wortlaut:** „bei einer nationalen Instanz“; ob die Beschwerde nach Art 144 B-VG oder ein anderes Rechtsmittel genügt, bleibt eine Wertung (`BVG.Beschwerde`).

## Nicht modelliert

* Der Maßstab der vertretbaren Behauptung (nach der Rechtsprechung des EGMR Voraussetzung des Art 13), das Verhältnis zu Art 6 und Art 35 EMRK, Rechtsmittel gegen Entscheidungen der obersten Gerichte, die Staatshaftung.
* Die Gründe, aus denen das Rechtsmittel in Strafsachen ausgeübt werden kann (Abs 1 Satz 2: „richtet sich nach dem Gesetz“, etwa Nichtigkeitsbeschwerde, Berufung), die Vorschriften der StPO im Einzelnen.
* Die Höhe der Entschädigung nach Art 3 des 7. ZP, die Frist zur Geltendmachung, das StEG im Einzelnen.

## Spannungen

### Art 3 des 7. ZP gewährt eine Entschädigung nur bei Fehlurteil, nicht bei Haft vor einem Freispruch
**Art:** Einschränkung

**Wortlaut:** Art 3 des 7. ZP: „Ist jemand wegen einer strafbaren Handlung rechtskräftig verurteilt und ist das Urteil später aufgehoben oder der Verurteilte begnadigt worden, weil eine neue oder eine neu bekannt gewordene Tatsache schlüssig beweist, daß ein Fehlurteil vorlag, so ist derjenige, der auf Grund eines solchen Urteils eine Strafe verbüßt hat, entsprechend dem Gesetz oder der Übung des betreffenden Staates zu entschädigen“ (`NOR12016967`)

**Rechtsprechung:** VfGH G235/2015, 2. 7. 2016: „Art3 7. ZPEMRK gewährleistet ein Recht auf Entschädigung lediglich bei Fehlurteilen und ist daher auf Fälle von Haft, die sich im Nachhinein wegen eines Freispruches als ungerechtfertigt erweisen, ebenfalls nicht anwendbar.“

**Modell:** Das Modell folgt dem Wortlaut und der Entscheidung: Ohne rechtskräftige Verurteilung (`nein`) kein Anspruch nach Art 3 (`haft_nach_freispruch_kein_anspruch`). Der Wortlaut sagt das schon selbst („rechtskräftig verurteilt“); die Entscheidung bestätigt es für die Haft vor dem Freispruch.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Rechtsbehelfe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Garantien (Pruefung)

/-! ### Art 13 EMRK: wirksame Beschwerde -/

/-- Die Voraussetzungen des Art 13, einzeln benannt. -/
inductive Garantie13 where
  /-- Die Instanz: eine Beschwerde bei einer nationalen Instanz ist möglich. -/
  | nationaleInstanz
  /-- Die Beschwerde ist faktisch wirksam. -/
  | faktischWirksam
  /-- Die Beschwerde ist rechtlich wirksam. -/
  | rechtlichWirksam
  /-- Anwendbarkeit: ein Konventionsrecht ist verletzt worden. -/
  | verletzung
  deriving DecidableEq, Repr

/-- Eine Beschwerde, gemessen an Art 13 EMRK. Jede Wertung hat die Voreinstellung `offen`. -/
structure Beschwerde13 where
  /-- Ein in der Konvention festgelegtes Recht oder eine Freiheit ist verletzt worden. -/
  verletzung : Wertung := .offen
  /-- Es besteht die Möglichkeit, bei einer nationalen Instanz Beschwerde einzulegen. -/
  nationaleInstanz : Wertung := .offen
  /-- Die Beschwerde ist faktisch wirksam (verfahrensbeschleunigend oder nachfolgend, VfGH G1743/2023). -/
  faktischWirksam : Wertung := .offen
  /-- Die Beschwerde ist rechtlich wirksam. -/
  rechtlichWirksam : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von Art 13. -/
inductive Ergebnis13 where
  /-- Keine Verletzung feststehend (`nein`): Art 13 ist nicht berührt. -/
  | nichtBetroffen
  /-- Ein feststehender Mangel bei der genannten Voraussetzung. -/
  | verletzt (g : Garantie13)
  /-- Nicht entschieden, bei der genannten Voraussetzung. -/
  | offen (g : Garantie13)
  /-- Instanz, faktische und rechtliche Wirksamkeit sind `ja`, die Verletzung ist `ja`. -/
  | gewahrt
  deriving DecidableEq, Repr

/-- Die Voraussetzungen als Liste: feste drei Einträge. -/
def garantien13 (b : Beschwerde13) : List (Garantie13 × Wertung) :=
  [(.nationaleInstanz, b.nationaleInstanz), (.faktischWirksam, b.faktischWirksam),
   (.rechtlichWirksam, b.rechtlichWirksam)]

/-- Prüfung von Art 13. -/
def pruefeBeschwerde (b : Beschwerde13) : Ergebnis13 :=
  match b.verletzung with
  | .nein => .nichtBetroffen
  | .offen => .offen .verletzung
  | .ja =>
    match Garantien.pruefe (garantien13 b) with
    | .gewahrt => .gewahrt
    | .verletzt g => .verletzt g
    | .offen g => .offen g

/-- **Satz (gewahrt genau dann, wenn Verletzung und alle Garantien `ja` sind):** Ein `offen` genügt nie. -/
theorem beschwerde_gewahrt_iff (b : Beschwerde13) :
    pruefeBeschwerde b = .gewahrt ↔
      (b.verletzung = .ja ∧ b.nationaleInstanz = .ja ∧ b.faktischWirksam = .ja ∧ b.rechtlichWirksam = .ja) := by
  have key : Garantien.pruefe (garantien13 b) = .gewahrt ↔
      (b.nationaleInstanz = .ja ∧ b.faktischWirksam = .ja ∧ b.rechtlichWirksam = .ja) := by
    rw [Garantien.gewahrt_iff]; simp [garantien13]
  unfold pruefeBeschwerde
  cases hA : b.verletzung with
  | nein => simp
  | offen => simp
  | ja =>
    cases hp : Garantien.pruefe (garantien13 b) with
    | gewahrt => exact ⟨fun _ => ⟨rfl, key.1 hp⟩, fun _ => rfl⟩
    | verletzt g => exact ⟨fun h => (by cases h), fun hq => (by have := key.2 hq.2; rw [hp] at this; cases this)⟩
    | offen g => exact ⟨fun h => (by cases h), fun hq => (by have := key.2 hq.2; rw [hp] at this; cases this)⟩

/-- **Satz (ein feststehender Mangel schlägt Offen):** Ist die Verletzung `ja` und die rechtliche Wirksamkeit `nein`, ist das Ergebnis `verletzt`, gleich wie die übrigen ausfallen. -/
theorem beschwerde_mangel_schlaegt_offen (b : Beschwerde13) (hv : b.verletzung = .ja) (h : b.rechtlichWirksam = .nein) :
    ∃ g, pruefeBeschwerde b = .verletzt g := by
  obtain ⟨g, hg⟩ := Garantien.mangel_geht_vor_offen (garantien13 b) (.rechtlichWirksam, b.rechtlichWirksam)
    (by simp [garantien13]) h
  exact ⟨g, by simp [pruefeBeschwerde, hv, hg]⟩

/-- **Satz (die Voreinstellung ist offen):** Ohne Feststellung ist Art 13 weder gewahrt noch verletzt. -/
theorem beschwerde_voreinstellung_offen : pruefeBeschwerde ({} : Beschwerde13) = .offen .verletzung := by decide

/-- **Satz (offene Verletzung, feststehender Mangel):** Ist offen, ob ein Konventionsrecht verletzt ist, bleibt das Ergebnis `offen`, auch wenn eine Voraussetzung feststehend `nein` ist; `verletzt` verlangt, dass die Verletzung `ja` ist. -/
theorem offene_verletzung_bleibt_offen (b : Beschwerde13) (h : b.verletzung = .offen) :
    pruefeBeschwerde b = .offen .verletzung := by
  simp [pruefeBeschwerde, h]

/-- **Grenzfall (beide Seiten):** Dieselbe Beschwerde, rechtlich unwirksam (`nein`): bei offener Verletzung `offen`, bei feststehender Verletzung `verletzt`. -/
theorem unwirksam_je_nach_verletzung :
    pruefeBeschwerde { rechtlichWirksam := .nein } = .offen .verletzung ∧
    pruefeBeschwerde { verletzung := .ja, rechtlichWirksam := .nein } = .verletzt .rechtlichWirksam := by decide

/-- **Satz (Amtsträger-Zusatz, ausgewiesen):** Der Zusatz „selbst wenn die Verletzung von Personen begangen worden ist, die in amtlicher Eigenschaft gehandelt haben“ nimmt nichts aus: `Beschwerde13` hat kein Feld für den Handelnden. Zwei Beschwerden mit gleichen Wertungen haben gleiches Ergebnis. -/
theorem amtliche_eigenschaft_unerheblich (a b : Beschwerde13) (h : a = b) : pruefeBeschwerde a = pruefeBeschwerde b := by
  rw [h]

/-! ### Art 2 des 7. ZP: Rechtsmittel in Strafsachen -/

/-- Die Nachprüfung eines Strafurteils. Jede Wertung hat die Voreinstellung `offen`. -/
structure Nachpruefung where
  /-- Die Person wurde von einem Gericht wegen einer strafbaren Handlung verurteilt. -/
  verurteilt : Wertung := .offen
  /-- Das Urteil kann von einem übergeordneten Gericht nachgeprüft werden (nach der Erklärung Österreichs auch durch VwGH und VfGH). -/
  uebergeordnetesGericht : Wertung := .offen
  /-- Ausnahme: strafbare Handlung geringfügiger Art, wie sie durch Gesetz näher bestimmt ist. -/
  geringfuegig : Wertung := .offen
  /-- Ausnahme: Das Verfahren fand in erster Instanz vor dem obersten Gericht statt. -/
  erstInstanzOberstes : Wertung := .offen
  /-- Ausnahme: Die Person wurde nach einem gegen ihren Freispruch eingelegten Rechtsmittel verurteilt. -/
  nachFreispruchRechtsmittel : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von Art 2 des 7. ZP. -/
inductive ErgebnisNachpruefung where
  /-- Nicht verurteilt (`nein`): Art 2 ist nicht berührt. -/
  | nichtBetroffen
  /-- Nachprüfung durch ein übergeordnetes Gericht ist möglich (`ja`). -/
  | gewahrt
  /-- Keine Nachprüfung, aber eine Ausnahme des Abs 2 greift (`ja`). -/
  | ausgenommen
  /-- Verurteilt (`ja`), keine Nachprüfung (`nein`) und alle Ausnahmen `nein`: Art 2 ist verletzt. -/
  | verletzt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Ausnahmen des Abs 2 als Kleene-„oder“. -/
def ausnahmeAbs2 (n : Nachpruefung) : Wertung :=
  Wertung.oder n.geringfuegig (Wertung.oder n.erstInstanzOberstes n.nachFreispruchRechtsmittel)

/-- Prüfung von Art 2 des 7. ZP. -/
def pruefeNachpruefung (n : Nachpruefung) : ErgebnisNachpruefung :=
  match n.verurteilt with
  | .nein => .nichtBetroffen
  | _ =>
    if n.uebergeordnetesGericht = .ja ∧ n.verurteilt = .ja then .gewahrt
    else if ausnahmeAbs2 n = .ja ∧ n.verurteilt = .ja then .ausgenommen
    else if n.verurteilt = .ja ∧ n.uebergeordnetesGericht = .nein ∧ ausnahmeAbs2 n = .nein then .verletzt
    else .offen

/-- **Satz (verletzt genau dann, wenn verurteilt, keine Nachprüfung und keine Ausnahme feststehen):** -/
theorem nachpruefung_verletzt_iff (n : Nachpruefung) :
    pruefeNachpruefung n = .verletzt ↔
      (n.verurteilt = .ja ∧ n.uebergeordnetesGericht = .nein ∧ ausnahmeAbs2 n = .nein) := by
  unfold pruefeNachpruefung
  cases hv : n.verurteilt <;> cases hu : n.uebergeordnetesGericht <;> cases ha : ausnahmeAbs2 n <;> simp

/-- **Satz (offen ist nie gewahrt):** Ist das übergeordnete Gericht offen, ist das Ergebnis nie `gewahrt`. -/
theorem nachpruefung_offen_nie_gewahrt (n : Nachpruefung) (h : n.uebergeordnetesGericht = .offen) :
    pruefeNachpruefung n ≠ .gewahrt := by
  unfold pruefeNachpruefung
  cases hv : n.verurteilt <;> simp [h] <;> split <;> simp

/-- **Satz (eine feststehende Ausnahme schlägt Offen):** Ist die Person verurteilt und eine Ausnahme `ja`, ist das Ergebnis nicht `verletzt` und nicht `offen`, wenn die Nachprüfung nicht feststeht: `ausgenommen` oder `gewahrt`. -/
theorem nachpruefung_ausnahme (n : Nachpruefung) (hv : n.verurteilt = .ja) (h : ausnahmeAbs2 n = .ja) :
    pruefeNachpruefung n = .gewahrt ∨ pruefeNachpruefung n = .ausgenommen := by
  unfold pruefeNachpruefung
  rw [hv]
  by_cases hu : n.uebergeordnetesGericht = .ja <;> simp [hu, h]

/-- **Satz (die Voreinstellung ist offen):** -/
theorem nachpruefung_voreinstellung_offen : pruefeNachpruefung ({} : Nachpruefung) = .offen := by decide

/-- **Grenzfall (Verurteilung in erster Instanz vor dem obersten Gericht):** Keine Nachprüfung, Ausnahme `ja`: ausgenommen. -/
theorem beispiel_oberstes_gericht :
    pruefeNachpruefung
      { verurteilt := .ja, uebergeordnetesGericht := .nein, erstInstanzOberstes := .ja } = .ausgenommen := by decide

/-- **Grenzfall (zweite Seite):** Dieselbe Verurteilung ohne Ausnahme (alle `nein`): verletzt. -/
theorem beispiel_ohne_ausnahme :
    pruefeNachpruefung
      { verurteilt := .ja, uebergeordnetesGericht := .nein, geringfuegig := .nein,
        erstInstanzOberstes := .nein, nachFreispruchRechtsmittel := .nein } = .verletzt := by decide

/-! ### Art 3 des 7. ZP: Entschädigung bei Fehlurteilen -/

/-- Die Voraussetzungen des Anspruchs. Jede Wertung hat die Voreinstellung `offen`. -/
structure Entschaedigung where
  /-- Die Person ist wegen einer strafbaren Handlung rechtskräftig verurteilt worden. -/
  rechtskraeftigVerurteilt : Wertung := .offen
  /-- Das Urteil ist später aufgehoben oder die Person begnadigt worden. -/
  aufgehobenOderBegnadigt : Wertung := .offen
  /-- Grund dafür ist eine neue oder neu bekannt gewordene Tatsache, die schlüssig beweist, dass ein Fehlurteil vorlag. -/
  neueTatsache : Wertung := .offen
  /-- Die Person hat auf Grund des Urteils eine Strafe verbüßt. -/
  strafeVerbuesst : Wertung := .offen
  /-- Es ist nachgewiesen, dass das nicht rechtzeitige Bekanntwerden der Tatsache ganz oder teilweise der Person zuzuschreiben ist (`nein`: nicht nachgewiesen). -/
  zuzuschreibenNachgewiesen : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von Art 3 des 7. ZP. -/
inductive ErgebnisEntschaedigung where
  /-- Alle Voraussetzungen stehen: Anspruch auf Entschädigung nach dem Gesetz oder der Übung (die Höhe ist nicht modelliert). -/
  | anspruch
  /-- Eine Voraussetzung fehlt feststehend oder der Ausschluss ist nachgewiesen. -/
  | keinAnspruch
  /-- Nicht entschieden. Weder `anspruch` noch `keinAnspruch`. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Voraussetzungen als Kleene-„und“ (der Ausschluss verneint). -/
def voraussetzungenEntschaedigung (e : Entschaedigung) : Wertung :=
  Wertung.und (Wertung.und e.rechtskraeftigVerurteilt e.aufgehobenOderBegnadigt)
    (Wertung.und (Wertung.und e.neueTatsache e.strafeVerbuesst) (Wertung.nicht e.zuzuschreibenNachgewiesen))

/-- Prüfung von Art 3 des 7. ZP. -/
def pruefeEntschaedigung (e : Entschaedigung) : ErgebnisEntschaedigung :=
  match voraussetzungenEntschaedigung e with
  | .ja => .anspruch
  | .nein => .keinAnspruch
  | .offen => .offen

/-- **Satz (Anspruch genau dann, wenn alle Voraussetzungen stehen):** Ein `offen` genügt nie. -/
theorem anspruch_iff (e : Entschaedigung) :
    pruefeEntschaedigung e = .anspruch ↔
      (e.rechtskraeftigVerurteilt = .ja ∧ e.aufgehobenOderBegnadigt = .ja ∧ e.neueTatsache = .ja ∧
        e.strafeVerbuesst = .ja ∧ e.zuzuschreibenNachgewiesen = .nein) := by
  unfold pruefeEntschaedigung voraussetzungenEntschaedigung
  cases e.rechtskraeftigVerurteilt <;> cases e.aufgehobenOderBegnadigt <;> cases e.neueTatsache <;>
    cases e.strafeVerbuesst <;> cases e.zuzuschreibenNachgewiesen <;> simp [Wertung.und, Wertung.nicht]

/-- **Satz (eine fehlende Voraussetzung schlägt Offen):** Steht fest, dass die Person nicht rechtskräftig verurteilt wurde (`nein`), ist das Ergebnis `keinAnspruch`, gleich wie die anderen ausfallen. -/
theorem fehlende_voraussetzung_schlaegt_offen (e : Entschaedigung) (h : e.rechtskraeftigVerurteilt = .nein) :
    pruefeEntschaedigung e = .keinAnspruch := by
  unfold pruefeEntschaedigung voraussetzungenEntschaedigung
  cases e.aufgehobenOderBegnadigt <;> cases e.neueTatsache <;> cases e.strafeVerbuesst <;>
    cases e.zuzuschreibenNachgewiesen <;> simp [Wertung.und, Wertung.nicht, h]

/-- **Satz (die Voreinstellung ist offen):** -/
theorem entschaedigung_voreinstellung_offen : pruefeEntschaedigung ({} : Entschaedigung) = .offen := by decide

/-- **Satz (Haft vor einem Freispruch ist kein Fehlurteil):** Wer nie rechtskräftig verurteilt wurde (`nein`), hat keinen Anspruch nach Art 3 (VfGH G235/2015); der Anspruch nach Art 5 Abs 5 EMRK ist davon unabhängig. -/
theorem haft_nach_freispruch_kein_anspruch :
    pruefeEntschaedigung
      { rechtskraeftigVerurteilt := .nein, strafeVerbuesst := .ja } = .keinAnspruch := by decide

/-- **Grenzfall (Anspruch):** Rechtskräftig verurteilt, später aufgehoben wegen einer neuen Tatsache, Strafe verbüßt, nicht dem Betroffenen zuzuschreiben (`nein`): Anspruch. -/
theorem beispiel_anspruch :
    pruefeEntschaedigung
      { rechtskraeftigVerurteilt := .ja, aufgehobenOderBegnadigt := .ja, neueTatsache := .ja,
        strafeVerbuesst := .ja, zuzuschreibenNachgewiesen := .nein } = .anspruch := by decide

/-- **Grenzfall (zweite Seite):** Ist nachgewiesen, dass das späte Bekanntwerden dem Betroffenen zuzuschreiben ist (`ja`), besteht kein Anspruch. -/
theorem beispiel_zuzuschreiben :
    pruefeEntschaedigung
      { rechtskraeftigVerurteilt := .ja, aufgehobenOderBegnadigt := .ja, neueTatsache := .ja,
        strafeVerbuesst := .ja, zuzuschreibenNachgewiesen := .ja } = .keinAnspruch := by decide

end AustrianLawLean.EMRK.Rechtsbehelfe
