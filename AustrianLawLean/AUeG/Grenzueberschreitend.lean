import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Grenzüberschreitende Überlassung (§§ 15, 16, 16a AÜG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitskräfteüberlassungsgesetz (AÜG)
§ 15 (`NOR40142955`), § 16 (`NOR12103821`), § 16a (`NOR12117647`).

Zitate:
* **§ 16a AÜG:** „Auf Überlassungen innerhalb des Europäischen Wirtschaftsraumes (EWR) ist § 16 nicht
  anzuwenden.“
* **§ 16 Abs 1 AÜG:** „Die Überlassung von Arbeitskräften von Österreich in das Ausland ist nur
  zulässig, wenn eine Verordnung gemäß § 15 Abs. 1 Z 3 besteht oder ausnahmsweise eine Bewilligung
  gemäß Abs. 2 erteilt wurde.“
* **§ 16 Abs 2 AÜG:** „Die Bewilligung der Überlassung von Arbeitskräften von Österreich in das
  Ausland kann auf Antrag des Überlassers erteilt werden, wenn keine arbeitsmarktlichen oder
  volkswirtschaftlichen Gründe dagegen sprechen und der Schutz der Arbeitskräfte nicht gefährdet ist.“
* **§ 16 Abs 3 AÜG:** „Die Überlassung von Arbeitskräften vom Ausland nach Österreich ist nur zulässig,
  wenn ausnahmsweise eine Bewilligung gemäß Abs. 4 erteilt wurde.“
* **§ 16 Abs 4 AÜG:** „Die Bewilligung der Überlassung von Arbeitskräften vom Ausland nach Österreich
  kann auf Antrag des Beschäftigers erteilt werden, wenn 1. die Beschäftigung besonders qualifizierter
  Fachkräfte aus arbeitsmarktlichen und volkswirtschaftlichen Gründen unumgänglich notwendig ist, 2.
  diese Arbeitskräfte ausschließlich im Wege der Überlassung aus dem Ausland verfügbar sind und 3.
  deren Beschäftigung keine Gefährdung der Lohn- und Arbeitsbedingungen inländischer Arbeitnehmer
  bewirkt.“
* **§ 16 Abs 5 AÜG:** „Die Bewilligung nach Abs. 4 darf nicht erteilt werden, wenn der Beschäftiger 1.
  gegen die Vorschriften des Arbeitskräfteüberlassungsgesetzes verstoßen hat oder 2. unzulässige
  Arbeitsvermittlung betrieben hat oder 3. Verpflichtungen eines Arbeitgebers, die sich aus dem
  Arbeitsrecht einschließlich des Arbeitnehmerschutzes oder dem Sozialversicherungsrecht ergeben,
  erheblich verletzt hat.“
* **§ 15 Abs 1 Z 3 AÜG:** Der Bundesminister kann durch Verordnung festlegen, dass „3. die Überlassung
  von Arbeitskräften von Österreich in bestimmte Staaten zulässig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "AÜG §16" --gericht Justiz` am 4. Dezember 2026 (1 Treffer).
* **RS0114999** (OGH, `ECLI:AT:OGH0002:2001:RS0114999`, zu § 16 Abs 3 und 4 AÜG und § 29 AuslBG): Eine
  analoge Anwendung des § 29 AuslBG auf Dienstverschaffungsverträge zwischen ausländischem Überlasser
  und inländischem Beschäftiger, die sowohl gegen § 16 Abs 3 AÜG als auch § 4 AuslBG verstoßen,
  scheide aus; dem ausländischen Überlasser stehe bei Nichtigkeit des Vertrags auch kein
  bereicherungsrechtlicher Anspruch zu. Die Rechtsfolgen einer Überlassung ohne Bewilligung sind im
  Modell nicht abgebildet.

## Befunde

* **Innerhalb des EWR gilt § 16 nicht (`ewr_nicht_anwendbar`):** Überlassungen innerhalb des EWR
  brauchen keine Verordnung und keine Bewilligung nach § 16 (§ 16a). Das Ergebnis ist `.nichtAnwendbar`,
  nicht „zulässig“: ob die Überlassung sonst zulässig ist, sagt § 16 nicht. Es heißt auch nicht, dass
  sonst nichts gilt: Entgelt, Dienstzettel (§ 11 Abs 6) und Information (§ 12 Abs 3) bleiben.
* **Hinein nur mit Bewilligung (`ins_inland_nur_mit_bewilligung`):** Außerhalb des EWR ist die
  Überlassung nach Österreich ohne Bewilligung nach Abs 4 nie zulässig.
* **Bewilligung ausgeschlossen (`bewilligung_ausgeschlossen_bei_verstoss`):** Hat der Beschäftiger gegen
  das AÜG verstoßen, unzulässig vermittelt oder Arbeitgeberpflichten erheblich verletzt, darf nicht
  bewilligt werden (Abs 5), auch wenn die Voraussetzungen des Abs 4 vorliegen. Liegen diese vor und
  gibt es keinen Ausschlussgrund, ist die Bewilligung nur **möglich**: „kann erteilt werden“ ist
  Ermessen (Ergebnistyp `Bewilligung.erteilbar`, nicht „erteilt“).
* **„Erheblich verletzt“ ist eine Wertung (AP 209c, `pruefeBewilligung_wie_bisher`,
  `pruefeBewilligung_monoton_exakt`, `bewilligung_offen_beispiele`):** Ob der Beschäftiger Arbeitgeberpflichten (Arbeitsrecht,
  Arbeitnehmerschutz, Sozialversicherungsrecht) **erheblich** verletzt hat (Abs 5 Z 3), ist keine Tatsache, sondern eine Wertung
  des Gewichts der Verletzung; sie steht im Modell auf `offen`, bis jemand sie entscheidet (früher `Bool := false`, also
  stillschweigend „keine erhebliche Verletzung“). Bei offener Wertung ist das Ergebnis `Bewilligung.ausschlussOffen`, nie
  `erteilbar` und nie „nicht ausgeschlossen“: mit `ja` ist es `ausgeschlossen`, mit `nein` `erteilbar` oder `voraussetzungFehlt`.
  Steht ein Ausschlussgrund der Z 1 oder Z 2 fest, schlägt das Feststehende das Offene (`ausgeschlossen`). Bewusst grob: Fehlt
  zugleich eine Voraussetzung des Abs 4, ist in beiden Verfeinerungen nichts erteilbar (`ausgeschlossen` gegen
  `voraussetzungFehlt`), das Ergebnis bleibt dennoch `ausschlussOffen`, weil sich der Grund unterscheidet.

## Nicht modelliert

* Welche Staaten Verordnungen nach § 15 Abs 1 Z 3 erfassen (Parameter), die Verordnungsermächtigungen
  nach § 15 Abs 1 Z 1 und 2 (Höchstanteile, Höchstdauer) samt der Grenze von einem Zehntel (§ 15
  Abs 2), Befristung und Widerruf der Bewilligung (Abs 6 und 7), Entsendung und Verwaltungsstrafen
  (§ 22), das Verfahren, und was im Einzelfall „arbeitsmarktliche Gründe“ oder „Gefährdung“ sind
  (Parameter).

**Annahmen:** Wer die Wertung „erhebliche Verletzung“ entscheidet (`ja` oder `nein`), nennt die Annahme dort, wo er das Ergebnis
liest (so `Faelle.Leiharbeit.variante_ausland`). Die übrigen Merkmale des Abs 4 und 5 (Verstoß gegen das AÜG, unzulässige
Vermittlung, Notwendigkeit, Gefährdung inländischer Arbeitnehmer) bleiben Tatsachen-Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AUeG.Grenzueberschreitend

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Richtung der Überlassung über die Grenze. -/
inductive Richtung where
  /-- Von Österreich in das Ausland (§ 16 Abs 1 und 2). -/
  | insAusland
  /-- Vom Ausland nach Österreich (§ 16 Abs 3 bis 5). -/
  | insInland
  deriving DecidableEq, Repr

/-- Die für § 16 AÜG maßgebenden Tatsachen. -/
structure Lage where
  richtung : Richtung
  /-- § 16a: Die Überlassung geschieht innerhalb des Europäischen Wirtschaftsraumes. -/
  innerhalbEwr : Bool := false
  /-- § 16 Abs 1: Für den Zielstaat besteht eine Verordnung nach § 15 Abs 1 Z 3. -/
  verordnungFuerZielstaat : Bool := false
  /-- Eine Bewilligung wurde erteilt (Abs 2 bzw. Abs 4). -/
  bewilligungErteilt : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 16 und § 16a AÜG. -/
inductive Pruefung16 where
  /-- § 16a: Innerhalb des EWR ist § 16 nicht anzuwenden. Das ist keine Aussage „zulässig“: § 16 sagt
      dazu nichts, ob die Überlassung sonst zulässig ist, bleibt offen. -/
  | nichtAnwendbar
  /-- Nach § 16 zulässig (Verordnung oder Bewilligung liegt vor). -/
  | zulaessig
  /-- Nach § 16 nicht zulässig (weder Verordnung noch Bewilligung, soweit erforderlich). -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 16 und § 16a AÜG. Innerhalb des EWR ist § 16 nicht anzuwenden (`.nichtAnwendbar`). Ins Ausland:
    Verordnung oder Bewilligung. Ins Inland: nur mit Bewilligung. -/
def pruefe16 (l : Lage) : Pruefung16 :=
  if l.innerhalbEwr then .nichtAnwendbar
  else
    match l.richtung with
    | .insAusland => if l.verordnungFuerZielstaat || l.bewilligungErteilt then .zulaessig else .unzulaessig
    | .insInland => if l.bewilligungErteilt then .zulaessig else .unzulaessig

/-- Satz zu § 16a: Innerhalb des EWR ist § 16 nicht anzuwenden. -/
theorem ewr_nicht_anwendbar (l : Lage) (h : l.innerhalbEwr = true) : pruefe16 l = .nichtAnwendbar := by
  simp [pruefe16, h]

/-- Satz zu § 16 Abs 3: Außerhalb des EWR ist die Überlassung nach Österreich ohne Bewilligung nie
    zulässig (auch nicht mit einer Verordnung nach § 15 Abs 1 Z 3, die nur Überlassungen von Österreich
    ins Ausland betrifft). -/
theorem ins_inland_nur_mit_bewilligung (v : Bool) :
    pruefe16 { richtung := .insInland, innerhalbEwr := false, verordnungFuerZielstaat := v,
               bewilligungErteilt := false } = .unzulaessig := by
  cases v <;> decide

/-- Nicht-Leerheit: Alle Ausgänge. Ins Ausland außerhalb des EWR mit Verordnung zulässig, ohne
    Verordnung und Bewilligung nicht, mit Bewilligung ja; ins Inland nur mit Bewilligung; im EWR
    ist § 16 nicht anzuwenden. -/
example :
    pruefe16 { richtung := .insAusland, verordnungFuerZielstaat := true } = .zulaessig ∧
    pruefe16 { richtung := .insAusland } = .unzulaessig ∧
    pruefe16 { richtung := .insAusland, bewilligungErteilt := true } = .zulaessig ∧
    pruefe16 { richtung := .insInland, bewilligungErteilt := true } = .zulaessig ∧
    pruefe16 { richtung := .insInland } = .unzulaessig ∧
    pruefe16 { richtung := .insInland, innerhalbEwr := true } = .nichtAnwendbar := by decide

/-- Ergebnis der Prüfung, ob eine Bewilligung nach § 16 Abs 4 und 5 AÜG in Frage kommt. -/
inductive Bewilligung where
  /-- Ein Ausschlussgrund nach Abs 5 liegt vor: darf nicht erteilt werden. -/
  | ausgeschlossen
  /-- Eine Voraussetzung nach Abs 4 fehlt: kann nicht erteilt werden. -/
  | voraussetzungFehlt
  /-- Voraussetzungen erfüllt, kein Ausschlussgrund: Die Behörde „kann“ erteilen (Ermessen). -/
  | erteilbar
  /-- Ob die Bewilligung wegen einer erheblichen Verletzung von Arbeitgeberpflichten (Abs 5 Z 3) ausgeschlossen ist, ist nicht
      entschieden (Wertung), und kein anderer Ausschlussgrund steht fest: Mit `ja` ist es `ausgeschlossen`, mit `nein`
      `erteilbar` oder `voraussetzungFehlt`. Weder „erteilbar“ noch „nicht ausgeschlossen“. Bewusst grob: Fehlt zugleich eine
      Voraussetzung des Abs 4, wird in keiner Verfeinerung erteilt (`ausgeschlossen` gegen `voraussetzungFehlt`), das Ergebnis
      bleibt trotzdem `ausschlussOffen`, weil sich der Grund unterscheidet. -/
  | ausschlussOffen
  deriving DecidableEq, Repr

/-- Antrag des Beschäftigers auf Bewilligung der Überlassung vom Ausland nach Österreich. Die Voreinstellung der Wertung
    `erheblicheVerletzung` ist `offen`. -/
structure Antrag where
  /-- Abs 4 Z 1: besonders qualifizierte Fachkräfte unumgänglich notwendig. -/
  qualifizierteFachkraefteNotwendig : Bool
  /-- Abs 4 Z 2: nur im Wege der Überlassung aus dem Ausland verfügbar. -/
  nurDurchUeberlassungVerfuegbar : Bool
  /-- Abs 4 Z 3: keine Gefährdung der Lohn- und Arbeitsbedingungen inländischer Arbeitnehmer. -/
  keineGefaehrdungInlaendischer : Bool
  /-- Abs 5 Z 1: Verstoß des Beschäftigers gegen das AÜG. -/
  verstossGegenAueG : Bool := false
  /-- Abs 5 Z 2: unzulässige Arbeitsvermittlung. -/
  unzulaessigeVermittlung : Bool := false
  /-- Abs 5 Z 3: erhebliche Verletzung von Arbeitgeberpflichten (Arbeitsrecht, Arbeitnehmerschutz,
      Sozialversicherungsrecht). Eine Wertung (das Gewicht der Verletzung), kein Faktum; Voreinstellung offen. -/
  erheblicheVerletzung : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 16 Abs 5: Ist ein Ausschlussgrund gegeben? Z 1 und Z 2 (Tatsachen) oder Z 3 (Wertung), Kleene-`oder`. Steht Z 1 oder Z 2 fest, ist
    das Ergebnis `ja`, auch bei offener Wertung. -/
def ausschlussW (a : Antrag) : Wertung :=
  Wertung.oder (Wertung.ofBool (a.verstossGegenAueG || a.unzulaessigeVermittlung)) a.erheblicheVerletzung

/-- § 16 Abs 4 und 5 AÜG. Ein Ausschlussgrund nach Abs 5 geht vor: `ja` schließt aus, bei `offen` ist das Ergebnis
    `ausschlussOffen` (nie `erteilbar`), bei `nein` entscheiden die Voraussetzungen des Abs 4. -/
def pruefeBewilligung (a : Antrag) : Bewilligung :=
  match ausschlussW a with
  | .ja => .ausgeschlossen
  | .offen => .ausschlussOffen
  | .nein =>
    if a.qualifizierteFachkraefteNotwendig && a.nurDurchUeberlassungVerfuegbar &&
        a.keineGefaehrdungInlaendischer then .erteilbar
    else .voraussetzungFehlt

/-- Satz zu Abs 5: Mit einem Ausschlussgrund ist die Bewilligung ausgeschlossen, selbst wenn die
    Voraussetzungen des Abs 4 vorliegen. Z 1 und Z 2 sind Tatsachen und schlagen auch die offene Wertung der Z 3
    (feststehend schlägt offen). -/
theorem bewilligung_ausgeschlossen_bei_verstoss (a : Antrag)
    (h : a.verstossGegenAueG = true ∨ a.unzulaessigeVermittlung = true ∨
         a.erheblicheVerletzung = .ja) :
    pruefeBewilligung a = .ausgeschlossen := by
  unfold pruefeBewilligung ausschlussW
  rcases h with h | h | h
  · simp [h, Wertung.oder, Wertung.ofBool]
  · simp [h, Wertung.oder, Wertung.ofBool]
  · rw [h]
    cases a.verstossGegenAueG <;> cases a.unzulaessigeVermittlung <;> simp [Wertung.oder, Wertung.ofBool]

/-- Satz zu Abs 4: Fehlt eine der drei Voraussetzungen und liegt kein Ausschlussgrund vor, ist
    die Bewilligung nicht erteilbar. -/
theorem erteilbar_braucht_alle_drei (a : Antrag) (h : pruefeBewilligung a = .erteilbar) :
    a.qualifizierteFachkraefteNotwendig = true ∧ a.nurDurchUeberlassungVerfuegbar = true ∧
    a.keineGefaehrdungInlaendischer = true := by
  obtain ⟨x, y, z, p, q, r⟩ := a
  cases x <;> cases y <;> cases z <;> cases p <;> cases q <;> cases r <;>
    simp_all [pruefeBewilligung, ausschlussW, Wertung.oder, Wertung.ofBool]

/-- Nicht-Leerheit: Alle Ausgänge (die Wertung ist ausdrücklich angegeben; mit der Voreinstellung `offen` ist das Ergebnis
    `ausschlussOffen`). -/
example :
    pruefeBewilligung ⟨true, true, true, false, false, .nein⟩ = .erteilbar ∧
    pruefeBewilligung ⟨true, true, true, true, false, .nein⟩ = .ausgeschlossen ∧
    pruefeBewilligung ⟨true, false, true, false, false, .nein⟩ = .voraussetzungFehlt ∧
    pruefeBewilligung ⟨true, true, true, false, false, .ja⟩ = .ausgeschlossen ∧
    pruefeBewilligung ⟨true, true, true, false, false, .offen⟩ = .ausschlussOffen := by decide

/-! ## Offene Wertung: erhebliche Verletzung (§ 16 Abs 5 Z 3) -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung entschieden, rechnet `pruefeBewilligung` wie die frühere Bool-Fassung
    (`erheblicheVerletzung : Bool`, `ja` als `true`): Ein Ausschlussgrund schließt aus, sonst entscheiden die Voraussetzungen
    des Abs 4. -/
theorem pruefeBewilligung_wie_bisher (a : Antrag) (h : a.erheblicheVerletzung ≠ .offen) :
    pruefeBewilligung a =
      if a.verstossGegenAueG || a.unzulaessigeVermittlung || decide (a.erheblicheVerletzung = .ja) then .ausgeschlossen
      else if a.qualifizierteFachkraefteNotwendig && a.nurDurchUeberlassungVerfuegbar &&
          a.keineGefaehrdungInlaendischer then .erteilbar
      else .voraussetzungFehlt := by
  unfold pruefeBewilligung ausschlussW
  cases hw : a.erheblicheVerletzung <;> rw [hw] at h <;> try exact absurd rfl h
  all_goals
    cases a.verstossGegenAueG <;> cases a.unzulaessigeVermittlung <;> simp [Wertung.oder, Wertung.ofBool]

/-- Der Antrag als Eingabe: `a'` verfeinert `a`, wenn es sich nur in der Wertung `erheblicheVerletzung` unterscheidet und diese
    verfeinert; entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Antrag :=
  ⟨fun a a' => ∃ w, a' = { a with erheblicheVerletzung := w } ∧ Wertung.Verfeinert a.erheblicheVerletzung w,
   fun a => a.erheblicheVerletzung ≠ .offen⟩

/-- Die Bewilligungsprüfung als flacher Ergebnistyp mit dem Offen-Ausgang `Bewilligung.ausschlussOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Bewilligung :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Bewilligung.ausschlussOffen

/-- Hilfssatz: Der Ausschlussgrund nach Abs 5 ist monoton und exakt (aus den Kombinatoren: `Exakt.ofBool_oder`,
    `exakt_wertung`, `Exakt.zerlegt`): feststehende Tatsachen links, die Wertung rechts, Kleene-`oder`. -/
private theorem ausschluss_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton ausschlussW ∧ Grundlagen.WertungSchnittstelle.Exakt ausschlussW := by
  have hfix : ∀ a a' : Antrag, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert a a' →
      (fun c => Wertung.oder (Wertung.ofBool (a'.verstossGegenAueG || a'.unzulaessigeVermittlung)) c) =
      (fun c => Wertung.oder (Wertung.ofBool (a.verstossGegenAueG || a.unzulaessigeVermittlung)) c) := by
    rintro a _ ⟨w, rfl, _⟩; rfl
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (a : Antrag) (c : Wertung) => Wertung.oder (Wertung.ofBool (a.verstossGegenAueG || a.unzulaessigeVermittlung)) c)
      (r := fun (a : Antrag) => a.erheblicheVerletzung)
      (fun a c c' h => Wertung.oder_mono (Wertung.verfeinert_refl _) h) hfix
      (by rintro a _ ⟨w, rfl, hw⟩; exact hw),
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (a : Antrag) (c : Wertung) => Wertung.oder (Wertung.ofBool (a.verstossGegenAueG || a.unzulaessigeVermittlung)) c)
      (r := fun (a : Antrag) => a.erheblicheVerletzung)
      (fun a => Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _ Grundlagen.WertungSchnittstelle.exakt_wertung)
      hfix (fun a c h => ⟨{ a with erheblicheVerletzung := c }, ⟨c, rfl, h⟩, rfl⟩)⟩

/-- **Satz (Monotonie und Exaktheit, `pruefeBewilligung`, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich das
    Ergebnis: `ausschlussOffen` darf sich entscheiden, Entschiedenes bleibt. Und das Ergebnis ist genau dann `ausschlussOffen`,
    wenn zwei Verfeinerungen der Wertung verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`): mit `ja` ist es
    `ausgeschlossen`, mit `nein` nie. Der Beweis folgt aus `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem pruefeBewilligung_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton pruefeBewilligung ∧
      Grundlagen.WertungSchnittstelle.Exakt pruefeBewilligung := by
  obtain ⟨hm, he⟩ := ausschluss_monoton_exakt
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Bewilligung.ausschlussOffen ausschlussW
    (fun _ => .ausgeschlossen)
    (fun a => if a.qualifizierteFachkraefteNotwendig && a.nurDurchUeberlassungVerfuegbar &&
        a.keineGefaehrdungInlaendischer then .erteilbar else .voraussetzungFehlt)
    (fun a => by unfold pruefeBewilligung; cases ausschlussW a <;> rfl) hm he
    (fun _ _ _ => rfl) (by rintro a _ ⟨w, rfl, _⟩; rfl)
    (fun _ => by simp) (fun a => by split <;> simp) (fun a _ => by split <;> simp)

/-- **Satz (Monotonie, `pruefeBewilligung`):** Aus `pruefeBewilligung_monoton_exakt`. -/
theorem pruefeBewilligung_monoton : Grundlagen.WertungSchnittstelle.Monoton pruefeBewilligung :=
  pruefeBewilligung_monoton_exakt.1

/-- **Satz (Exaktheit, `pruefeBewilligung`):** Aus `pruefeBewilligung_monoton_exakt`. -/
theorem pruefeBewilligung_exakt : Grundlagen.WertungSchnittstelle.Exakt pruefeBewilligung :=
  pruefeBewilligung_monoton_exakt.2

/-- **Satz (Vollständigkeit, `pruefeBewilligung`, Schnittstelle):** Ist die Wertung entschieden, ist das Ergebnis nie
    `ausschlussOffen`. -/
theorem pruefeBewilligung_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig pruefeBewilligung :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro a _ ha ⟨w, rfl, hw⟩; rw [← Wertung.gleich_wenn_bestimmt hw ha])
    pruefeBewilligung_exakt

/-- **Beispiel (offene Wertung, AP 209c):** Bei der Voreinstellung (erhebliche Verletzung offen) ist die Bewilligung weder
    erteilbar noch ausgeschlossen (`ausschlussOffen`), auch wenn alle Voraussetzungen des Abs 4 vorliegen und auch wenn eine fehlt.
    Mit `ja` ist sie ausgeschlossen, mit `nein` entscheidet Abs 4. Ein Verstoß gegen das AÜG (Z 1) oder unzulässige Vermittlung
    (Z 2) schlägt die offene Wertung. -/
theorem bewilligung_offen_beispiele :
    ({ qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := true,
       keineGefaehrdungInlaendischer := true } : Antrag).erheblicheVerletzung = .offen ∧
    pruefeBewilligung { qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := true,
                        keineGefaehrdungInlaendischer := true } = .ausschlussOffen ∧
    pruefeBewilligung { qualifizierteFachkraefteNotwendig := false, nurDurchUeberlassungVerfuegbar := true,
                        keineGefaehrdungInlaendischer := true } = .ausschlussOffen ∧
    pruefeBewilligung { qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := true,
                        keineGefaehrdungInlaendischer := true, erheblicheVerletzung := .ja } = .ausgeschlossen ∧
    pruefeBewilligung { qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := true,
                        keineGefaehrdungInlaendischer := true, erheblicheVerletzung := .nein } = .erteilbar ∧
    pruefeBewilligung { qualifizierteFachkraefteNotwendig := false, nurDurchUeberlassungVerfuegbar := true,
                        keineGefaehrdungInlaendischer := true, erheblicheVerletzung := .nein } = .voraussetzungFehlt ∧
    pruefeBewilligung { qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := true,
                        keineGefaehrdungInlaendischer := true, verstossGegenAueG := true } = .ausgeschlossen ∧
    pruefeBewilligung { qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := true,
                        keineGefaehrdungInlaendischer := true, unzulaessigeVermittlung := true } = .ausgeschlossen := by
  decide

end AustrianLawLean.AUeG.Grenzueberschreitend
