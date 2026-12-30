import AustrianLawLean.UGB.Unternehmer
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.EStG.Gewinnermittlung
import AustrianLawLean.EStG.Pauschalierung
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.EStG.Absetzbetraege

/-!
# Fall 5.1: Nebenberuflich selbständig

## Sachverhalt

Lena ist als Angestellte in einer Agentur beschäftigt. Aus dem Dienstverhältnis hat sie 2026
Einkünfte aus nichtselbständiger Arbeit von 32 000 Euro (nach Abzug der Sozialversicherungsbeiträge
und der Werbungskosten). Nebenbei gestaltet sie seit Jahresbeginn Websites für kleine Betriebe: auf
eigene Rechnung, laufend und um Geld zu verdienen. Eine Gewerbeanmeldung hat sie noch nicht
erstattet; Vorstrafen oder eine Insolvenz gibt es nicht. 2026 erzielt sie 40 000 Euro Umsatz (ohne
Umsatzsteuer) und hat 9 000 Euro Ausgaben, darin 4 000 Euro Beiträge zur gewerblichen
Sozialversicherung. Bücher führt sie nicht.

Braucht Lena einen Gewerbeschein, ein Befähigungszeugnis, muss sie Umsatzsteuer verrechnen und
bilanzieren? Was passiert, wenn sie 2027 mehr Umsatz macht (58 000 oder 65 000 Euro)? Wäre die
Pauschalierung für sie besser als die Einnahmen-Ausgaben-Rechnung? Und wie viel Einkommensteuer zahlt
sie 2026 mit dem Gehalt zusammen mehr als ohne die Nebentätigkeit?

## Was der Fall zeigt

* **Gewerbe:** Die Nebentätigkeit ist gewerbsmäßig (selbständig, regelmäßig, mit Ertragsabsicht,
  § 1 Abs 2 GewO). Im Modell nimmt Lena an, dass sie nicht in § 94 GewO angeführt ist, also ein
  freies Gewerbe: kein Befähigungsnachweis, aber Gewerbeanmeldung bei der Bezirksverwaltungsbehörde
  (`lena_gewerbe`). Wäre es eine Unternehmensberatung (§ 94 Z 74), fehlte ihr der Befähigungsnachweis.
* **Unternehmerin, aber nicht rechnungslegungspflichtig:** Sie betreibt ein Unternehmen
  (§ 1 UGB), das Erste Buch gilt für sie; unter 700 000 Euro Umsatz besteht keine Rechnungslegungspflicht
  (§ 189 Abs 1 Z 3 UGB; für Geschäftsjahre ab 2027 eine Million, `UGB.Rechnungslegung.schwelleCent`), also darf sie die Einnahmen-Ausgaben-Rechnung wählen (`lena_unternehmerin`).
* **Kleinunternehmerin:** 40 000 Euro Umsatz sind befreit; ohne Umsatzsteuer, aber auch ohne
  Vorsteuerabzug. Bei 58 000 Euro im Jahr 2027 bleibt das Jahr befreit (Toleranz bis 60 500 Euro),
  2028 aber nicht mehr, weil das Vorjahr über 55 000 Euro lag; bei 65 000 Euro endet die Befreiung
  schon mit dem Überschreiten der Toleranzgrenze (`lena_kleinunternehmerin`).
* **Gewinn und Pauschale:** Nach der Einnahmen-Ausgaben-Rechnung ist der Gewinn 31 000 Euro (40 000
  Euro Einnahmen minus 9 000 Euro Ausgaben). Die Kleinunternehmerpauschalierung (§ 17 Abs 3a EStG) ist
  für sie möglich, weil die Umsatzsteuerbefreiung gilt: 20 % von 40 000 Euro (Dienstleistungsbetrieb) sind
  8 000 Euro Pauschale, daneben zählen nur die Sozialversicherungsbeiträge von 4 000 Euro; der Gewinn
  beträgt dann 28 000 Euro, 3 000 Euro weniger als nach der Einnahmen-Ausgaben-Rechnung, weil ihre
  übrigen Ausgaben (5 000 Euro) unter der Pauschale liegen (`lena_gewinn`). Bei der Pauschalierung
  steht nur der Grundfreibetrag zu (15 % des Gewinns, hier 4 200 Euro).
* **Einkommensteuer:** Nach dem Tarif 2026 (`EStG.Tarif`) steigt die Steuer von 4 693 Euro (nur Gehalt)
  auf 13 767 Euro mit Pauschalierung (Einkommen 55 800 Euro) beziehungsweise 14 787 Euro mit
  Einnahmen-Ausgaben-Rechnung (Einkommen 58 350 Euro): Die Pauschalierung spart 1 020 Euro. Die Mehrsteuer
  von 9 074 Euro liegt unter dem Gewinn von 28 000 Euro, die Nebentätigkeit lohnt vor Sozialversicherung
  und sonstigen Abzügen immer (nach `Tarif.mehr_brutto_mehr_netto`). Der Verkehrsabsetzbetrag ist bei
  beiden Einkommen gleich (`lena_steuer`). Die Nebeneinkünfte übersteigen 730 Euro: Lena wird veranlagt.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Wortlaut in den importierten Modulen: UGB § 1
(`NOR40069773`), § 4 (`NOR40069776`), § 189 (`NOR40283046`; bis 2026 `NOR40275554`), § 221 (`NOR40275559`); GewO § 1
(`NOR40204188`), § 5 (`NOR40194266`), § 13 (`NOR40263411`), § 16 (`NOR40058312`), § 94
(`NOR40194282`), § 339 (`NOR40263417`); UStG § 6 (`NOR40273856`); EStG § 4 (`NOR40279886`), § 10
(`NOR40279887`), § 17 (`NOR40279889`), § 33 (`NOR40279893`), § 41 (`NOR40274881`).

## Nicht modelliert

* Dass die Websitegestaltung ein „Dienstleistungsbetrieb“ mit 20 % Pauschale ist, ist eine Annahme: Das
  hängt von der Branchenkennzahl nach § 1 Abs 1 Dienstleistungsbetriebe-Verordnung ab
  und ist hier nicht geprüft; sonst gilt der Satz von 45 %.
* Sozialversicherung (GSVG): Die Beiträge sind eine Annahme im Sachverhalt (4 000 Euro). Nicht
  abgebildet sind Mindestbeitragsgrundlage, Beitragsgrundlage nach dem Gewinn, Kleinunternehmergrenze
  der Sozialversicherung und die Pflichtversicherung als Angestellte neben der Gewerbeversicherung.
* Die Einordnung von Websitegestaltung unter ein freies oder reglementiertes Gewerbe: Annahme im
  Sachverhalt. Die Mitgliedschaft in der Wirtschaftskammer.
* Der Familienbonus Plus und andere Absetzbeträge außer dem Verkehrsabsetzbetrag, Sonderausgaben,
  außergewöhnliche Belastungen, Sonderzahlungen mit festem Steuersatz (§ 67), Vorauszahlungen und die
  Wirkung des Gewinnfreibetrags über 33 000 Euro. Die Umsatzsteuererklärung des Kleinunternehmers, die
  Rechnungsangaben (§ 11 UStG) und die Gewerbeanmeldung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 5.1: Nebenberuflich selbständig (GewO, UGB, UStG, EStG mit Tarif) | `lena_gewerbe`, `lena_kleinunternehmerin`, `lena_steuer`

namespace AustrianLawLean.Faelle.Nebenberuflich

open AustrianLawLean EStG GewO UGB UStG

/-- Lenas Nebentätigkeit nach § 1 GewO: selbständig, regelmäßig, Ertragsabsicht. -/
def taetigkeit : Gewerbe.Taetigkeit :=
  { selbstaendig := true, regelmaessig := true, ertragsabsicht := true }

/-- Teil 1: Gewerbsmäßig, im Modell freies Gewerbe, kein Befähigungsnachweis nötig. Ohne Anmeldung darf
    sie nicht ausüben, mit Anmeldung schon; wäre die Tätigkeit eine Unternehmensberatung (§ 94 Z 74),
    fehlte der Befähigungsnachweis. -/
theorem lena_gewerbe :
    Gewerbe.gewerbsmaessig taetigkeit = true ∧
    Gewerbe.einordnung taetigkeit none none = .freiesGewerbe ∧
    Gewerbe.befaehigungsnachweis .freiesGewerbe = some false ∧
    Gewerbe.ausuebung .freiesGewerbe {} false false = .anmeldungFehlt ∧
    Gewerbe.ausuebung .freiesGewerbe {} false true = .anmeldungBefaehigungUndKeinAusschluss ∧
    Gewerbe.ausuebung
      (Gewerbe.einordnung taetigkeit none (some (.reglementiert Gewerbe.zUnternehmensberatung)))
      {} false true = .befaehigungsnachweisFehlt := by decide

/-- Lena nach dem UGB. -/
def lenaUGB : Unternehmer.Sachverhalt := { dauerhafteOrganisation := true }

/-- Teil 2: Lena ist Unternehmerin (§ 1 UGB), das Erste Buch gilt. Ihr Umsatz von 40 000 Euro liegt
    unter 700 000 Euro (ab 2027 unter einer Million): keine Rechnungslegungspflicht, die Einnahmen-Ausgaben-Rechnung ist zulässig
    (§ 4 Abs 3 EStG, solange sie nicht freiwillig Bücher führt). -/
theorem lena_unternehmerin :
    Unternehmer.istUnternehmer lenaUGB = true ∧
    Unternehmer.erstesBuch lenaUGB = .anwendbar ∧
    Rechnungslegung.pflicht ⟨2026, 1, 1⟩ (fun _ => 4000000) 5 = some false ∧
    Rechnungslegung.pflicht ⟨2027, 1, 1⟩ (fun _ => 4000000) 5 = some false ∧
    Gewinnermittlung.zulaessigFuer .sonstigerUnternehmer false false = true ∧
    Gewinnermittlung.zulaessigFuer .sonstigerUnternehmer false true = false := by decide

/-- Teil 3: Umsatzsteuer. 2026 (Vorjahr null, da Beginn im Jahr): befreit; 2027 mit 58 000 Euro: noch
    befreit bis Jahresende, 2028 nicht mehr; 2027 mit 65 000 Euro: nicht mehr ab dem Überschreiten
    der Toleranzgrenze. Befreit heißt: kein Vorsteuerabzug; mit Verzicht (§ 6 Abs 3) ist sie
    steuerpflichtig und hat Vorsteuerabzug, und der Verzicht bindet fünf Jahre. -/
theorem lena_kleinunternehmerin :
    Kleinunternehmer.lage true false 0 4000000 = .befreit ∧
    Kleinunternehmer.vorsteuerabzug (Kleinunternehmer.lage true false 0 4000000) = some false ∧
    Kleinunternehmer.lage true false 4000000 5800000 = .befreitBisJahresende ∧
    Kleinunternehmer.lage true false 5800000 100000 = .steuerpflichtigWegenVorjahr ∧
    Kleinunternehmer.lage true false 4000000 6500000 = .steuerpflichtigAbUeberschreiten ∧
    Kleinunternehmer.vorsteuerabzug (Kleinunternehmer.lage true true 0 4000000) = some true ∧
    Kleinunternehmer.gebunden 2026 2030 = true ∧ Kleinunternehmer.gebunden 2026 2031 = false := by decide

/-- Teil 4: Gewinn nach der Einnahmen-Ausgaben-Rechnung 31 000 Euro (40 000 minus 9 000), Grundfreibetrag
    4 650 Euro. Die Pauschale eines Dienstleistungsbetriebs beträgt 8 000 Euro; mit den Beiträgen von
    4 000 Euro ergibt die Pauschalierung einen Gewinn von 28 000 Euro, weil die übrigen tatsächlichen
    Ausgaben nur 5 000 Euro betragen und damit unter der Pauschale liegen (die Beiträge sind in beiden
    Wegen abzugsfähig). Die Pauschalierung ist für Lena möglich (Umsatzsteuerbefreiung, keine Bücher). -/
theorem lena_gewinn :
    Gewinnermittlung.gewinn 4000000 900000 = 3100000 ∧
    Gewinnermittlung.grundfreibetragCent 3100000 = 465000 ∧
    Pauschalierung.kuPauschaleCent .dienstleistung 4000000 = 800000 ∧
    Pauschalierung.kuGewinn .dienstleistung 4000000 400000 = 2800000 ∧
    Pauschalierung.kuMoeglich true true .befreit = true ∧
    Pauschalierung.kuGewinn .dienstleistung 4000000 400000 ≤
      Gewinnermittlung.gewinn 4000000 500000 - (400000 : Nat) := by decide

/-- Lenas Einkünfte aus nichtselbständiger Arbeit in Cent. -/
def gehaltCent : Nat := 3200000

/-- Einkommen, wenn der Gewinn `g` (in Cent) bleibt: Gehalt plus Gewinn nach Grundfreibetrag
    (bei Pauschalierung steht nur der Grundfreibetrag zu, § 10 Abs 1 Z 6 EStG). -/
def einkommen (g : Int) : Nat := gehaltCent + (Gewinnermittlung.gewinnNachGrundfreibetrag g).toNat

set_option maxRecDepth 4000 in
/-- Teil 5: Einkommensteuer 2026 in vollen Euro nach § 33 Abs 1 mit Rundung (§ 39 Abs 3). Nur mit Gehalt:
    4 693 Euro; mit Pauschalierung (Gewinn 28 000 Euro, Einkommen 55 800 Euro) 13 767 Euro; mit der
    Einnahmen-Ausgaben-Rechnung (Gewinn 31 000 Euro, Einkommen 58 350 Euro) 14 787 Euro. Die Mehrsteuer
    von 9 074 Euro ist weniger als der Gewinn von 28 000 Euro. Der Verkehrsabsetzbetrag ist in allen
    Fällen gleich (Dienstverhältnis, kein Pendlerpauschale, Einkommen über der Einschleifgrenze des
    Zuschlags). Die Nebeneinkünfte (Gewinn nach Grundfreibetrag, 23 800 Euro) übersteigen 730 Euro:
    Veranlagung. -/
theorem lena_steuer :
    einkommen 2800000 = 5580000 ∧ einkommen 3100000 = 5835000 ∧
    Tarif.festgesetzt Tarif.tarif2026 gehaltCent = 4693 ∧
    Tarif.festgesetzt Tarif.tarif2026 (einkommen 2800000) = 13767 ∧
    Tarif.festgesetzt Tarif.tarif2026 (einkommen 3100000) = 14787 ∧
    Tarif.festgesetzt Tarif.tarif2026 (einkommen 2800000) - Tarif.festgesetzt Tarif.tarif2026 gehaltCent
      = 9074 ∧
    9074 * 100 < 2800000 ∧
    Absetzbetraege.verkehrsabsetzbetragCent Absetzbetraege.betraege2026 true false gehaltCent =
      Absetzbetraege.verkehrsabsetzbetragCent Absetzbetraege.betraege2026 true false (einkommen 2800000) ∧
    Absetzbetraege.verkehrsabsetzbetragCent Absetzbetraege.betraege2026 true false gehaltCent =
      Absetzbetraege.verkehrsabsetzbetragCent Absetzbetraege.betraege2026 true false (einkommen 3100000) ∧
    Gewinnermittlung.veranlagungspflichtig (Gewinnermittlung.gewinnNachGrundfreibetrag 2800000) = true ∧
    Gewinnermittlung.gewinnNachGrundfreibetrag 2800000 = 2380000 := by decide

/-- Allgemein, für jeden Gewinn `g` (auch Verlust): Wer neben dem Gehalt einen Gewinn hat, hat nach der
    Tarifsteuer (exakt, vor der Rundung auf volle Euro) nie weniger übrig als mit dem Gehalt allein
    (Tarif 2026). Die Nebentätigkeit lohnt vor Sozialversicherung und anderen Abzügen also immer. -/
theorem nebentaetigkeit_lohnt (g : Int) :
    Tarif.nettoGenau Tarif.tarif2026 gehaltCent ≤ Tarif.nettoGenau Tarif.tarif2026 (einkommen g) := by
  have hle : gehaltCent ≤ einkommen g := Nat.le_add_right _ _
  exact Tarif.mehr_brutto_mehr_netto Tarif.tarif2026 hle

/-- Der Fall aus Teil 5 als Beispiel zum allgemeinen Satz: bei 28 000 Euro Gewinn. -/
example : Tarif.nettoGenau Tarif.tarif2026 gehaltCent ≤
    Tarif.nettoGenau Tarif.tarif2026 (einkommen 2800000) := nebentaetigkeit_lohnt 2800000

end AustrianLawLean.Faelle.Nebenberuflich
