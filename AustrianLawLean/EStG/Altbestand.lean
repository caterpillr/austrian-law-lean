import AustrianLawLean.EStG.Krypto
import AustrianLawLean.Grundlagen.Datum

/-!
# Altbestand bei Wertpapieren und Fonds (§ 124b Z 185 EStG 1988, § 30 EStG alt)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. EStG 1988 § 124b (`NOR40282710`),
§ 27 (`NOR40282696`), § 31 (`NOR40137548`); historische Fassung von § 30 (Stand 31. Dezember 2011,
`NOR40124303`; die geltende Fassung `NOR40279891` regelt nur noch Grundstücke).
Zitate ohne Änderungsvermerk wurden am 5. Dezember 2026 gelesen, damals: § 124b `NOR40280839`, § 27 `NOR40278425`.

Zitate:
* **§ 124b Z 185 lit a EStG** (gekürzt): „§ 27 Abs. 3 und 4 in der Fassung des Budgetbegleitgesetzes
  2011, BGBl. I Nr. 111/2010 sind ab 1. April 2012 erstmals anzuwenden auf – Beteiligungen, die am 31.
  März 2012 die Voraussetzungen des § 31 erfüllen; bei vor dem 1. Jänner 2011 erworbenen Beteiligungen,
  an denen der Steuerpflichtige zum 31. März 2012 mit weniger als einem Prozent beteiligt ist, gilt
  dies nur dann, wenn die Beteiligungen innerhalb der Frist gemäß § 31 Abs. 1 oder innerhalb einer
  durch das Umgründungssteuergesetz verlängerten Frist veräußert wird; – Anteile an Körperschaften,
  die nach dem 31. Dezember 2010 entgeltlich erworben worden sind; – Anteilscheine an Investmentfonds
  im Sinne des Investmentfondsgesetzes und an Immobilienfonds im Sinne des
  Immobilien-Investmentfondsgesetzes, die nach dem 31. Dezember 2010 entgeltlich erworben worden sind;
  – alle anderen Wirtschaftsgüter und Derivate im Sinne des § 27 Abs. 3 und 4, die nach dem 31. März
  2012 entgeltlich erworben worden sind; dies umfasst auch Kapitalanlagen im Sinne der Z 85.“
* **§ 124b Z 185 lit b Satz 1 EStG:** „§ 31 ist letztmalig für Veräußerungen vor dem 1. April 2012
  anzuwenden.“
* **§ 124b Z 185 lit c EStG** (gekürzt): „Auf vor dem 1. April 2012 erworbene Forderungswertpapiere im
  Sinne des § 93 Abs. 3 Z 1 bis 3 in der Fassung vor dem Budgetbegleitgesetz 2011, BGBl. I Nr. 111/2010
  (zB Nullkuponanleihen und Indexzertifikate) sind § 21, § 22, § 23, § 27, § 37 Abs. 8, § 42 Abs. 1 Z
  4, § 93 und § 95 bis § 97 in der Fassung vor dem Budgetbegleitgesetz 2011, BGBl. I Nr. 111/2010
  weiter anzuwenden, wobei ab dem 1. Jänner 2016 abweichend von § 37 Abs. 8 und § 95 Abs. 1 der
  besondere Steuersatz bzw. die Kapitalertragsteuer 27,5% beträgt.“
* **§ 30 Abs 1 Z 1 lit b EStG, Fassung vom 31. Dezember 2011:** „Spekulationsgeschäfte sind: 1.
  Veräußerungsgeschäfte, bei denen der Zeitraum zwischen Anschaffung und Veräußerung beträgt: […] b)
  Bei anderen Wirtschaftsgütern nicht mehr als ein Jahr.“
* **§ 27b Abs 1 und § 124b Z 384 lit a EStG** (Krypto, nur zum Vergleich): siehe `EStG/Krypto`; dort
  gilt § 27b für Kryptowährungen, die „nach dem 28. Februar 2021“ angeschafft wurden.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **EStR 2000 Rz 6103** (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitt 20.1.1.3, Kapitelfassung ab 8. 5. 2025; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/estr-2000/rz-6103`; Quelle: Bundesministerium für Finanzen, Findok): „Zu beachten ist jedoch, dass die generelle Besteuerung von Substanzgewinnen und Derivaten nur nach einem bestimmten Stichtag entgeltlich erworbenes "Neuvermögen" betrifft. Für die Abgrenzung von Alt- und Neuvermögen ist nach der Vermögensart zu unterscheiden“. Die Tabelle der Randzahl nennt als letzten Tag des entgeltlichen Erwerbs von Altvermögen den 31. 12. 2010 für Anteile an Körperschaften und Investmentfondsanteile und den 31. 3. 2012 für sonstiges Kapitalvermögen (Anleihen, Derivate), Neuvermögen ab 1. 1. 2011 beziehungsweise 1. 4. 2012. Verhältnis zum modellierten Gesetz (§ 124b Z 185 lit a EStG 1988, `NOR40280839`): **deckt** die drei Stichtage (`stichtagAnteile`, `stichtagSonstige`, `anleihe_stichtag_2012`) und die Sonderregel für Beteiligungen nach § 31 alt (Parameter `wesentlich`). Die Randzahl **ergänzt** die Fußnote 3 zu § 124b Z 184 (bei entgeltlichem Erwerb von sonstigem Kapitalvermögen ab 1. 10. 2011 bleibt es für die Veräußerung vor dem 1. 4. 2012 bei § 30 alt, „ewig“ als Spekulationsgeschäft); die Z 184 ist im Modul nicht modelliert (**offen**).

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §124b Z185" --gericht Vwgh` (2 Treffer).
* **VwGH Ra 2022/13/0017 (RS L06, ECLI:AT:VWGH:2022:RA2022130017.L06)**, im Wortlaut: Für die Abgrenzung zwischen dem Spekulationstatbestand nach § 30 Abs. 1 Z 2 EStG 1988 vor dem Budgetbegleitgesetz 2011 und der Besteuerung nach § 27 Abs. 4 und § 27a Abs. 3 Z 3 sei »bei einem Stillhalter […] auf das
  Datum des Abschlusses der Derivatposition abzustellen«. **Anwendung** (nicht im Rechtssatz): Das
  Modell nimmt als Stichtag für Derivate den Zeitpunkt des Erwerbs (`Gegenstand.derivat`).
* VwGH Ro 2024/15/0023 (Rechtssatz zu Z 185 und § 27 Abs 5 Z 7, Stiftungszuwendungen) betrifft nicht
  Wertpapiere und wird nicht verwendet.

## Befunde

* **Wer Aktien oder Fondsanteile vor dem 1. Jänner 2011 gekauft hat und heute verkauft, zahlt nichts
  (`altbestand_aktie_steuerfrei`)**; wer sie ab dem 1. Jänner 2011 gekauft hat, wird nach § 27 Abs 3
  besteuert (`neubestand_aktie`). Für Anleihen, Zertifikate und Derivate gilt der spätere Stichtag
  31. März 2012 (`anleihe_stichtag_2012`).
  Annahme: Die Beteiligung ist keine wesentliche im Sinn von § 31 alt, und die Veräußerung liegt
  nach dem 31. März 2012. Das betrifft nur die Veräußerung: Dividenden und ausschüttungsgleiche Erträge
  aus Altbestand bleiben steuerpflichtig (Z 185 erfasst nur § 27 Abs 3 und 4).
* **Die alte Ein-Jahres-Frist hat heute keinen Anwendungsfall:** Sie traf nur Veräußerungen bis 31. März
  2012; jede heutige Veräußerung liegt danach (`nach_maerz_2012_nie_spekulation`), und was vor 2011
  gekauft wurde, ist längst über ein Jahr gehalten. Das Modell zeigt sie nur als Geschichte.
* **Die Veräußerung bis 31. März 2012 war noch ein Spekulationsgeschäft, wenn sie binnen eines Jahres
  nach der Anschaffung erfolgte (`alte_frist_ein_jahr`)**; § 31 gilt „letztmalig für Veräußerungen vor
  dem 1. April 2012“, danach ist der Altbestand steuerfrei (`nach_maerz_2012_nie_spekulation`).
* **Eine wesentliche Beteiligung am 31. März 2012 ist nie Altbestand (`wesentliche_ist_neubestand`)**.
  Ob die Beteiligung wesentlich war, ist Parameter (der Wortlaut von § 31 alt ist im RIS nicht
  abrufbar, die Grenze von einem Prozent steht nur in der Z 185).
* **Krypto und Wertpapiere haben dieselbe Gestalt, nur andere Stichtage (`krypto_stichtag_gleich`)**:
  `Krypto.altbestand` ist genau Erwerb nicht nach dem 28. Februar 2021 in der Form von
  `nachStichtag`. Der Unterschied ist die Folge: Bei Krypto bleibt der Altbestand wegen der
  Frist des § 31 nur nach einem Jahr steuerfrei, bei Wertpapieren fällt § 31 weg (lit b), der Altbestand
  ist steuerfrei.
* **Eine neue Behaltefrist für Wertpapiere ist im RIS nicht kundgemacht (Stand 5. Dezember 2026):**
  § 27 und § 27a lauten am 1. Jänner 2027 und am 1. Jänner 2028 wie heute, § 124b am 1. Jänner 2028
  ebenso (`--datum`-Abfrage, Wortlaut verglichen, nur die Fußzeile unterscheidet sich). Das Modell enthält keine.

## Nicht modelliert

* Forderungswertpapiere, die vor dem 1. April 2012 erworben wurden (Z 185 lit c, etwa
  Nullkuponanleihen): Es gilt altes Recht weiter, das Modell gibt nur `altForderungswertpapier` aus.
* Tilgungsplan-Regel (lit d), Abschichtungsüberschüsse stiller Gesellschafter (lit e), Altemissionen
  (Z 186), Umgründungen und die Verlängerung von Fristen dadurch, Anschaffungskosten am 1. April 2012
  bei unbekanntem Wert (lit a letzter Teil, Verordnung).
* Die Voraussetzungen der wesentlichen Beteiligung nach § 31 alt (Parameter `wesentlich`) und die
  Sonderregel für vor 2011 erworbene Beteiligungen unter einem Prozent bei Veräußerung innerhalb der
  Frist (lit a, zweiter Halbsatz).
* Unentgeltlicher Erwerb (Anschaffungszeitpunkt des Rechtsvorgängers, § 27a Abs 4 Z 1), Tausch.
* Betriebsvermögen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 124b Z 185 EStG, § 30 EStG alt, VwGH Ra 2022/13/0017 | `altbestand_aktie_steuerfrei`, `stichtag_trennt`, `nach_maerz_2012_nie_spekulation`, `krypto_stichtag_gleich`

namespace AustrianLawLean.EStG.Altbestand

open Grundlagen

/-! ## Stichtage -/

/-- Gemeinsame Gestalt aller Stichtagsregeln dieser Art: Der Gegenstand ist Neubestand, wenn er
    **nach** dem letzten Tag des Altbestands erworben wurde („nach dem 31. Dezember 2010“,
    „nach dem 31. März 2012“, bei Krypto „nach dem 28. Februar 2021“). -/
def nachStichtag (letzterAltTag erwerb : Datum) : Bool := Datum.lt letzterAltTag erwerb

/-- Letzter Tag des Altbestands bei Anteilen an Körperschaften und Fondsanteilen
    (§ 124b Z 185 lit a, zweiter und dritter Teilstrich: „nach dem 31. Dezember 2010“). -/
def stichtagAnteile : Datum := ⟨2010, 12, 31⟩

/-- Letzter Tag des Altbestands bei allen anderen Wirtschaftsgütern und Derivaten
    (§ 124b Z 185 lit a, vierter Teilstrich: „nach dem 31. März 2012“). -/
def stichtagSonstige : Datum := ⟨2012, 3, 31⟩

/-- Letzter Tag des Altbestands bei Kryptowährungen (§ 124b Z 384 lit a, siehe `EStG/Krypto`). -/
def stichtagKrypto : Datum := ⟨2021, 2, 28⟩

/-- Erster Tag, an dem § 31 nicht mehr anzuwenden ist (§ 124b Z 185 lit b: „letztmalig für
    Veräußerungen vor dem 1. April 2012“). -/
def ende31 : Datum := ⟨2012, 4, 1⟩

/-- Was veräußert wird (Z 185 lit a unterscheidet nach dem Gegenstand). -/
inductive Gegenstand where
  /-- Anteile an Körperschaften (zweiter Teilstrich), etwa Aktien. -/
  | koerperschaftsanteil
  /-- Anteilscheine an Investmentfonds im Sinn des InvFG (dritter Teilstrich). -/
  | fondsanteil
  /-- Anteilscheine an Immobilienfonds im Sinn des ImmoInvFG (dritter Teilstrich). -/
  | immobilienfondsanteil
  /-- Forderungswertpapier im Sinn von lit c (Anleihe, Nullkupon, Indexzertifikat). -/
  | forderungswertpapier
  /-- Derivat oder anderes Wirtschaftsgut des § 27 Abs 3 und 4 (vierter Teilstrich). -/
  | derivat
  deriving DecidableEq, Repr

/-- Letzter Tag des Altbestands je Gegenstand (Z 185 lit a). -/
def stichtag : Gegenstand → Datum
  | .koerperschaftsanteil => stichtagAnteile
  | .fondsanteil => stichtagAnteile
  | .immobilienfondsanteil => stichtagAnteile
  | .forderungswertpapier => stichtagSonstige
  | .derivat => stichtagSonstige

/-- Das Rechtsregime einer Veräußerung. -/
inductive Behandlung where
  /-- § 27 Abs 3 oder 4 gilt (Neubestand): Erlös minus Anschaffungskosten, besonderer Satz. -/
  | kapitalvermoegen
  /-- Altbestand, Veräußerung vor dem 1. April 2012 binnen eines Jahres: Spekulationsgeschäft
      nach § 30 Abs 1 Z 1 lit b (Fassung 2011). -/
  | spekulationsgeschaeftAlt
  /-- Altbestand, nicht mehr steuerbar: steuerfrei. -/
  | steuerfreiAltbestand
  /-- Altbestand an Forderungswertpapieren (Z 185 lit c): altes Recht gilt weiter, vom Modell
      nicht ausgerechnet. -/
  | altForderungswertpapier
  deriving DecidableEq, Repr

/-- Z 185 lit a: Gilt § 27 Abs 3 und 4 für diesen Erwerb? Ja bei Erwerb nach dem Stichtag des
    Gegenstands, und bei einer am 31. März 2012 wesentlichen Beteiligung (erster Teilstrich; nur
    Körperschaftsanteile), `wesentlich` ist Parameter. -/
def neuesRecht (g : Gegenstand) (erwerb : Datum) (wesentlich : Bool) : Bool :=
  nachStichtag (stichtag g) erwerb || (wesentlich && g == .koerperschaftsanteil)

/-- Die alte Spekulationsfrist: § 30 Abs 1 Z 1 lit b (Fassung 2011) „nicht mehr als ein Jahr“
    zwischen Anschaffung und Veräußerung. -/
def innerhalbEinemJahr (erwerb veraeusserung : Datum) : Bool :=
  Datum.le veraeusserung (Datum.plusJahre erwerb 1)

/-- Rechtsregime einer Veräußerung nach Gegenstand, Erwerbstag und Veräußerungstag (Z 185). -/
def behandlung (g : Gegenstand) (erwerb veraeusserung : Datum) (wesentlich : Bool) : Behandlung :=
  if neuesRecht g erwerb wesentlich then .kapitalvermoegen
  else if g == .forderungswertpapier then .altForderungswertpapier
  else if Datum.lt veraeusserung ende31 && innerhalbEinemJahr erwerb veraeusserung
    then .spekulationsgeschaeftAlt
  else .steuerfreiAltbestand

/-! ## Sätze -/

/-- Eine Aktie, am 15. Mai 2009 gekauft, am 10. März 2026 verkauft: steuerfreier Altbestand. -/
theorem altbestand_aktie_steuerfrei :
    behandlung .koerperschaftsanteil ⟨2009, 5, 15⟩ ⟨2026, 3, 10⟩ false = .steuerfreiAltbestand := by
  decide

/-- Eine Aktie, am 2. Jänner 2015 gekauft: Neubestand. Ebenso ein Fonds vom 1. Jänner 2011 (erster
    Tag nach dem Stichtag), aber nicht einer vom 31. Dezember 2010. -/
theorem neubestand_aktie :
    behandlung .koerperschaftsanteil ⟨2015, 1, 2⟩ ⟨2026, 3, 10⟩ false = .kapitalvermoegen ∧
    behandlung .fondsanteil ⟨2011, 1, 1⟩ ⟨2026, 3, 10⟩ false = .kapitalvermoegen ∧
    behandlung .fondsanteil ⟨2010, 12, 31⟩ ⟨2026, 3, 10⟩ false = .steuerfreiAltbestand := by
  decide

/-- Für Derivate gilt der Stichtag 31. März 2012; Forderungswertpapiere davor bleiben beim alten
    Recht. -/
theorem anleihe_stichtag_2012 :
    behandlung .derivat ⟨2012, 3, 31⟩ ⟨2026, 3, 10⟩ false = .steuerfreiAltbestand ∧
    behandlung .derivat ⟨2012, 4, 1⟩ ⟨2026, 3, 10⟩ false = .kapitalvermoegen ∧
    behandlung .forderungswertpapier ⟨2011, 6, 1⟩ ⟨2026, 3, 10⟩ false = .altForderungswertpapier ∧
    behandlung .forderungswertpapier ⟨2012, 4, 1⟩ ⟨2026, 3, 10⟩ false = .kapitalvermoegen := by
  decide

/-- Historisch (Veräußerungen bis 31. März 2012, heute ohne Anwendungsfall): Am 3. Mai 2010 gekauft und am
    20. Dezember 2010 oder am 3. Mai 2011 (genau ein Jahr) veräußert: Spekulationsgeschäft; am 4. Mai 2011
    (mehr als ein Jahr) steuerfrei. -/
theorem alte_frist_ein_jahr :
    behandlung .koerperschaftsanteil ⟨2010, 5, 3⟩ ⟨2010, 12, 20⟩ false = .spekulationsgeschaeftAlt ∧
    behandlung .koerperschaftsanteil ⟨2010, 5, 3⟩ ⟨2011, 5, 3⟩ false = .spekulationsgeschaeftAlt ∧
    behandlung .koerperschaftsanteil ⟨2010, 5, 3⟩ ⟨2011, 5, 4⟩ false = .steuerfreiAltbestand := by
  decide

/-- Wer nach dem 31. März 2012 verkauft, hat nie ein Spekulationsgeschäft nach altem Recht, gleich
    wie kurz er gehalten hat (Z 185 lit b). -/
theorem nach_maerz_2012_nie_spekulation (g : Gegenstand) (e v : Datum) (w : Bool)
    (h : Datum.lt v ende31 = false) : behandlung g e v w ≠ .spekulationsgeschaeftAlt := by
  unfold behandlung
  rw [h]
  split <;> (try split) <;> simp

/-- Eine wesentliche Beteiligung (Parameter) an einer Körperschaft ist nie Altbestand. -/
theorem wesentliche_ist_neubestand (e v : Datum) :
    behandlung .koerperschaftsanteil e v true = .kapitalvermoegen := by
  simp [behandlung, neuesRecht]

/-- Ein Altbestand wird nie als Neubestand behandelt: Wer nach dem Stichtag kauft, ist Neubestand,
    und umgekehrt gilt für Erwerb am oder vor dem Stichtag ohne wesentliche Beteiligung nie
    `kapitalvermoegen`. -/
theorem stichtag_trennt (g : Gegenstand) (e v : Datum) :
    (behandlung g e v false = .kapitalvermoegen ↔ nachStichtag (stichtag g) e = true) := by
  unfold behandlung neuesRecht
  cases g <;> simp <;> (try split) <;> simp_all

/-- Beispiel: Veräußerung des Altbestands ist nicht leer erfüllt, die Fälle treffen alle vier
    Ausgänge der Behandlung. -/
theorem alle_ausgaenge :
    behandlung .koerperschaftsanteil ⟨2015, 1, 2⟩ ⟨2026, 3, 10⟩ false = .kapitalvermoegen ∧
    behandlung .koerperschaftsanteil ⟨2010, 5, 3⟩ ⟨2010, 12, 20⟩ false = .spekulationsgeschaeftAlt ∧
    behandlung .koerperschaftsanteil ⟨2009, 5, 15⟩ ⟨2026, 3, 10⟩ false = .steuerfreiAltbestand ∧
    behandlung .forderungswertpapier ⟨2011, 6, 1⟩ ⟨2026, 3, 10⟩ false = .altForderungswertpapier := by
  decide

/-- Schnittstelle zu Krypto: `Krypto.altbestand` (Jahr und Monat) ist für jeden gültigen Tag genau
    nicht nach dem 28. Februar 2021 erworben in der gemeinsamen Form `nachStichtag`. -/
theorem krypto_stichtag_gleich (d : Datum) (h : d.gueltig = true) :
    Krypto.altbestand d.jahr d.monat = !(nachStichtag stichtagKrypto d) := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  have key : d.jahr = 2021 → d.monat = 2 → d.tag ≤ 28 := by
    intro hj hm
    rw [hj, hm] at h4
    exact h4
  unfold Krypto.altbestand nachStichtag stichtagKrypto Datum.lt
  rw [Bool.eq_iff_iff]
  simp
  omega

end AustrianLawLean.EStG.Altbestand
