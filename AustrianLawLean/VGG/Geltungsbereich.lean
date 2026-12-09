/-!
# Verbrauchergewährleistung: Geltungsbereich und Abschnitte (§§ 1, 9, 16 VGG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Verbrauchergewährleistungsgesetz (VGG,
Gesetzesnummer `20011654`) § 1 (`NOR40237862`), § 9 (`NOR40237870`), § 16 (`NOR40237877`). Alle drei sind
seit 1. Jänner 2022 in Kraft; das RIS kennt (Abfrage mit Stichtag 1. Jänner 2028) keine kundgemachte künftige
Fassung dieser Paragraphen.

Zitate:
* **§ 1 Abs 1 VGG:** „Dieses Bundesgesetz gilt für zwischen Unternehmern und Verbrauchern (§ 1 KSchG)
  geschlossene Verträge 1. über den Kauf von Waren – das sind bewegliche körperliche Sachen – einschließlich
  solcher, die noch herzustellen sind, sowie 2. über die Bereitstellung digitaler Leistungen a) gegen eine
  Zahlung oder b) gegen die Hingabe von personenbezogenen Daten des Verbrauchers, es sei denn, der Unternehmer
  verarbeitet diese ausschließlich zur Bereitstellung der digitalen Leistungen oder zur Erfüllung von
  rechtlichen Anforderungen.“
* **§ 1 Abs 2 VGG (Auszug):** „Dieses Bundesgesetz gilt nicht für Verträge über 1. den Kauf lebender Tiere, 2.
  Dienstleistungen, die keine digitalen Dienstleistungen sind […] 10. Waren, die aufgrund von
  Zwangsvollstreckungsmaßnahmen oder anderen gerichtlichen Maßnahmen verkauft werden.“ Die Ziffern 3 bis 9
  (Kommunikationsdienste, Gesundheits-, Glücksspiel- und Finanzdienstleistungen, freie Software, öffentliche
  Darbietungen, Daten öffentlicher Stellen) fasst das Modell zu einem Parameter zusammen.
* **§ 1 Abs 3 VGG:** „§ 7 gilt auch für Verträge nach Abs. 1, die zwischen zwei Unternehmern geschlossen werden.“
* **§ 9 Abs 1 VGG:** „Dieser Abschnitt ist auf Verträge über den Kauf von Waren (§ 1 Abs. 1 Z 1) anzuwenden.“
  **Abs 2:** „Bei Waren mit digitalen Elementen ist dieser Abschnitt dann auch auf die in den Waren enthaltenen
  oder mit ihnen verbundenen digitalen Leistungen anzuwenden, wenn diese aufgrund des Vertrags mit den Waren
  bereitzustellen sind, unabhängig davon, ob die Bereitstellung durch den Unternehmer oder einen Dritten
  geschieht. Im Zweifel gilt die Bereitstellung der digitalen Leistungen als vom Vertrag umfasst.“ **Abs 3:**
  „Auf körperliche Datenträger, die nur als Träger digitaler Inhalte dienen, ist dieser Abschnitt nicht
  anzuwenden.“
* **§ 16 Abs 1 VGG:** „Dieser Abschnitt ist auf Verträge über die Bereitstellung digitaler Leistungen (§ 1 Abs.
  1 Z 2) anzuwenden.“ **Abs 3:** „Dieser Abschnitt ist auch auf körperliche Datenträger anzuwenden, die nur als
  Träger digitaler Inhalte dienen.“ **Abs 4:** „Dieser Abschnitt ist nicht auf in Waren enthaltene oder mit
  Waren verbundene digitale Leistungen anzuwenden, soweit diese in den Anwendungsbereich des 2. Abschnitts
  fallen (§ 9 Abs. 2).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `python3 tools/ris.py judikatur "VGG §1" --gericht Justiz` und `"VGG §9"`. Zum Geltungsbereich liegt
kein Rechtssatz vor, der über den Gesetzeswortlaut hinausgeht.

## Befunde

* **Wer nur digitale Leistungen schuldet, haftet nach dem 3. Abschnitt, wer eine Ware mit digitalen Elementen
  verkauft, nach dem 2. (`ware_mit_digitalem_element_zweiter_abschnitt`).** Beide Abschnitte schließen einander
  aus (§ 16 Abs 4): Ein Smart-TV mit mitgelieferter App fällt vollständig unter den Warenkauf, ein Abo einer
  App allein unter den 3. Abschnitt.
* **Ein Datenträger ist je nach Zweck Ware oder digitale Leistung (`datentraeger_ist_digitale_leistung`):** Eine
  DVD, die nur die Software trägt, ist nicht Ware im Sinn des 2. Abschnitts (§ 9 Abs 3), sondern fällt unter den
  3. Abschnitt (§ 16 Abs 3).
* **Zwischen zwei Unternehmern gilt nur die Aktualisierungspflicht (`b2b_hoechstens_aktualisierung`,
  `b2b_digitale_leistung_aktualisierung`):** Das VGG gilt nach § 1 Abs 1 nur im Verbrauchervertrag; § 7
  (Aktualisierungen bei Waren mit digitalen Elementen und bei digitalen Leistungen) wirkt nach § 1 Abs 3 auch im
  Unternehmergeschäft, also auch für ein Abo, das ein Unternehmer von einem Unternehmer bezieht (Modell: gegen Zahlung
  oder Daten wie in Abs 1 Z 2; Lesart des Wortlauts „Verträge nach Abs. 1“). Alles andere regelt dort das ABGB.
* **Ausgewiesen:** `tier_nie_erfasst`, `b2b_hoechstens_aktualisierung`, `b2b_digitale_leistung_aktualisierung`,
  `ware_mit_digitalem_element_zweiter_abschnitt` und `datentraeger_ist_digitale_leistung` entfalten nur die Fallunterscheidung
  in `anwendung`; die Rechtsaussage steckt in ihr, nicht in den Beweisen.
* **Lebende Tiere sind nie erfasst (`tier_nie_erfasst`):** Für sie bleibt § 922 ABGB und die Tiervermutung der
  §§ 925 bis 927 ABGB.

## Nicht modelliert

* Ob jemand Unternehmer oder Verbraucher ist (§ 1 KSchG, siehe `KSchG.Geltungsbereich`): Feld
  verbrauchergeschaeft.
* Die Zwecke der Datenverarbeitung bei der Hingabe von Daten in der Einzelheit (§ 1 Abs 1 Z 2 lit b): Feld
  datenAlsGegenleistung.
* Gemischte Verträge (§ 16 Abs 2: nur der digitale Teil unterliegt dem 3. Abschnitt) und Zeitpunkt der Anwendbarkeit
  (§ 29 Abs 2 und 3: Verträge ab 1. Jänner 2022).
* Die Ziffern 3 bis 9 des § 1 Abs 2 einzeln.
* Ob die Ausnahmen des § 1 Abs 2 auch die Aktualisierungspflicht im Unternehmergeschäft ausschließen (Abs 3 verweist auf
  „Verträge nach Abs. 1“); ob ein Datenträger im Unternehmergeschäft unter § 7 fällt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VGG.Geltungsbereich

/-- Gegenstand des Vertrags im Sinn des § 1 Abs 1 und 2 sowie der §§ 9 und 16 VGG. -/
inductive Gegenstand where
  /-- Ware: bewegliche körperliche Sache (§ 1 Abs 1 Z 1). -/
  | ware
  /-- Ware mit digitalen Elementen, deren digitale Leistung nach dem Vertrag mit der Ware bereitzustellen ist
      (§ 9 Abs 2). -/
  | wareMitDigitalemElement
  /-- Digitale Leistung allein: digitaler Inhalt oder digitale Dienstleistung (§ 1 Abs 1 Z 2). -/
  | digitaleLeistung
  /-- Körperlicher Datenträger, der nur als Träger digitaler Inhalte dient (§ 9 Abs 3, § 16 Abs 3). -/
  | datentraeger
  /-- Lebendes Tier (§ 1 Abs 2 Z 1). -/
  | lebendesTier
  /-- Dienstleistung, die keine digitale Dienstleistung ist (§ 1 Abs 2 Z 2). -/
  | sonstigeDienstleistung
  deriving DecidableEq, Repr

/-- Sachverhalt für den Geltungsbereich des VGG. -/
structure Vertrag where
  /-- Vertrag zwischen Unternehmer und Verbraucher (§ 1 Abs 1 VGG, § 1 KSchG). -/
  verbrauchergeschaeft : Bool
  /-- Gegenstand des Vertrags. -/
  gegenstand : Gegenstand
  /-- Digitale Leistung: gegen Zahlung (§ 1 Abs 1 Z 2 lit a). -/
  gegenZahlung : Bool := false
  /-- Digitale Leistung: gegen Hingabe personenbezogener Daten, die nicht ausschließlich zur Bereitstellung oder
      zur Erfüllung rechtlicher Anforderungen verarbeitet werden (§ 1 Abs 1 Z 2 lit b). -/
  datenAlsGegenleistung : Bool := false
  /-- Ware aufgrund von Zwangsvollstreckung oder anderen gerichtlichen Maßnahmen verkauft (§ 1 Abs 2 Z 10). -/
  gerichtlicherVerkauf : Bool := false
  /-- Eine der Ausnahmen des § 1 Abs 2 Z 3 bis 9 liegt vor. -/
  sonstigeAusnahme : Bool := false
  deriving DecidableEq, Repr

/-- Welche Regeln des VGG auf den Vertrag anzuwenden sind. -/
inductive Anwendung where
  /-- 2. Abschnitt (§§ 9 bis 15): Gewährleistung beim Warenkauf, bei Waren mit digitalen Elementen auch für deren
      digitale Leistungen (§ 9 Abs 2). -/
  | warenkauf
  /-- 3. Abschnitt (§§ 16 bis 27): digitale Leistungen. -/
  | digitaleLeistung
  /-- Nur § 7 (Aktualisierungspflicht) im Unternehmergeschäft (§ 1 Abs 3). -/
  | nurAktualisierungspflicht
  /-- Das VGG ist nicht anzuwenden; es gilt das ABGB. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 2: Eine digitale Leistung wird nur erfasst, wenn sie gegen Zahlung oder gegen Hingabe von Daten
    (im Sinn der lit b) bereitgestellt wird. -/
def digitaleLeistungErfasst (v : Vertrag) : Bool := v.gegenZahlung || v.datenAlsGegenleistung

/-- Anwendung des VGG auf einen Vertrag nach § 1 Abs 1 bis 3, § 9 Abs 1 bis 3 und § 16 Abs 1, 3 und 4 VGG.
    Zwischen Unternehmern gilt höchstens § 7: bei Waren mit digitalen Elementen und bei digitalen Leistungen, die
    gegen Zahlung oder Daten bereitgestellt werden (§ 1 Abs 3 mit Abs 1 Z 1 und 2, § 7 Abs 1 spricht von beiden);
    sonst entscheiden Ausnahmen (§ 1 Abs 2) und der Gegenstand. Im Unternehmergeschäft prüft das Modell die Ausnahmen
    des Abs 2 nicht (Parameter `sonstigeAusnahme` und `gerichtlicherVerkauf` wirken nur im Verbrauchergeschäft). -/
def anwendung (v : Vertrag) : Anwendung :=
  if !v.verbrauchergeschaeft then
    (if v.gegenstand = .wareMitDigitalemElement ||
        (v.gegenstand = .digitaleLeistung && digitaleLeistungErfasst v) then .nurAktualisierungspflicht
     else .nichtAnwendbar)
  else if v.sonstigeAusnahme then .nichtAnwendbar
  else
    match v.gegenstand with
    | .ware => if v.gerichtlicherVerkauf then .nichtAnwendbar else .warenkauf
    | .wareMitDigitalemElement => if v.gerichtlicherVerkauf then .nichtAnwendbar else .warenkauf
    | .digitaleLeistung => if digitaleLeistungErfasst v then .digitaleLeistung else .nichtAnwendbar
    | .datentraeger => if digitaleLeistungErfasst v then .digitaleLeistung else .nichtAnwendbar
    | .lebendesTier => .nichtAnwendbar
    | .sonstigeDienstleistung => .nichtAnwendbar

/-- Befund (§ 1 Abs 2 Z 1): Lebende Tiere sind nie erfasst, was immer sonst im Vertrag steht. -/
theorem tier_nie_erfasst (v : Vertrag) (h : v.gegenstand = .lebendesTier) :
    anwendung v = .nichtAnwendbar := by
  unfold anwendung
  cases hv : v.verbrauchergeschaeft <;> cases hs : v.sonstigeAusnahme <;> simp [h]

/-- Befund (§ 1 Abs 1 und 3): Ohne Verbrauchergeschäft bleibt höchstens die Aktualisierungspflicht des § 7. -/
theorem b2b_hoechstens_aktualisierung (v : Vertrag) (h : v.verbrauchergeschaeft = false) :
    anwendung v = .nurAktualisierungspflicht ∨ anwendung v = .nichtAnwendbar := by
  unfold anwendung
  simp only [h]
  by_cases hg : (v.gegenstand = .wareMitDigitalemElement ||
      (v.gegenstand = .digitaleLeistung && digitaleLeistungErfasst v)) = true <;> simp [hg]

/-- Befund (§ 1 Abs 3, § 7 Abs 1): Auch eine digitale Leistung, die ein Unternehmer einem Unternehmer gegen Zahlung
    bereitstellt, unterliegt der Aktualisierungspflicht des § 7 (§ 7 Abs 1 nennt Waren mit digitalen Elementen
    „sowie“ digitale Leistungen), sonst aber nicht dem VGG. -/
theorem b2b_digitale_leistung_aktualisierung (v : Vertrag) (h : v.verbrauchergeschaeft = false)
    (hg : v.gegenstand = .digitaleLeistung) (hz : v.gegenZahlung = true) :
    anwendung v = .nurAktualisierungspflicht := by
  unfold anwendung
  simp [h, hg, hz, digitaleLeistungErfasst]

/-- Befund (§ 9 Abs 2, § 16 Abs 4): Eine Ware mit digitalem Element unterliegt, wenn das VGG gilt, immer dem 2.
    Abschnitt und nie dem 3. -/
theorem ware_mit_digitalem_element_zweiter_abschnitt (v : Vertrag)
    (h : v.gegenstand = .wareMitDigitalemElement) :
    anwendung v ≠ .digitaleLeistung := by
  unfold anwendung
  cases hv : v.verbrauchergeschaeft <;> cases hs : v.sonstigeAusnahme <;> cases hg : v.gerichtlicherVerkauf <;>
    simp [h]

/-- Befund (§ 9 Abs 3, § 16 Abs 3): Ein reiner Datenträger ist nie Ware im Sinn des 2. Abschnitts; gilt das VGG
    (Zahlung, Verbrauchergeschäft, keine Ausnahme), unterliegt er dem 3. Abschnitt. -/
theorem datentraeger_ist_digitale_leistung (v : Vertrag) (h : v.gegenstand = .datentraeger)
    (hv : v.verbrauchergeschaeft = true) (hz : v.gegenZahlung = true) (hs : v.sonstigeAusnahme = false) :
    anwendung v = .digitaleLeistung := by
  unfold anwendung
  simp [h, hv, hz, hs, digitaleLeistungErfasst]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Jeder Ausgang von `VGG.Geltungsbereich.anwendung` kommt vor: Kauf eines Fernsehers (Ware), Streaming-Abo gegen Zahlung (digitale
    Leistung), Kauf eines Smart-TV zwischen zwei Unternehmern (nur § 7), Kauf eines Hundes (nicht anwendbar). -/
theorem beispiele_anwendung :
    anwendung { verbrauchergeschaeft := true, gegenstand := .ware } = .warenkauf ∧
    anwendung { verbrauchergeschaeft := true, gegenstand := .digitaleLeistung, gegenZahlung := true } =
      .digitaleLeistung ∧
    anwendung { verbrauchergeschaeft := false, gegenstand := .wareMitDigitalemElement } =
      .nurAktualisierungspflicht ∧
    -- digitale Leistung gegen Zahlung zwischen zwei Unternehmern: ebenfalls nur § 7
    anwendung { verbrauchergeschaeft := false, gegenstand := .digitaleLeistung, gegenZahlung := true } =
      .nurAktualisierungspflicht ∧
    anwendung { verbrauchergeschaeft := false, gegenstand := .ware } = .nichtAnwendbar ∧
    anwendung { verbrauchergeschaeft := true, gegenstand := .lebendesTier } = .nichtAnwendbar ∧
    -- kostenlose App ohne Datenhingabe: nicht erfasst
    anwendung { verbrauchergeschaeft := true, gegenstand := .digitaleLeistung } = .nichtAnwendbar ∧
    -- kostenlose App gegen Daten: erfasst
    anwendung { verbrauchergeschaeft := true, gegenstand := .digitaleLeistung, datenAlsGegenleistung := true } =
      .digitaleLeistung := by
  decide

end AustrianLawLean.VGG.Geltungsbereich
