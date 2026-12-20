import AustrianLawLean.EStG.AbsetzungAbnutzung
import AustrianLawLean.EStG.Arbeitgeberleistungen
import AustrianLawLean.Grundlagen.Datum

/-! # Abschreibung, Kilometergeld und Fahrzeugkosten

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, EStG 1988 §§ 7, 8, 13 und 26 (NOR40225593, NOR40225594, NOR40241821, NOR40280877), KmGV §§ 1 bis 5 (NOR40265938 bis NOR40265942), RGV § 10 (NOR40269627), PKW-Angemessenheitsverordnung §§ 1 bis 4 (NOR40058879 bis NOR40058882) und Sachbezugswerteverordnung §§ 4 und 8 (NOR40280684, NOR40280685).

§ 4 Abs 1 KmGV (sinngemäß): Die pauschale Berücksichtigung der Fahrzeugaufwendungen durch Kilometergeld ist nur für Fahrzeuge zulässig, die nicht zum Betriebsvermögen gehören.

Das Modul sammelt sechs Rechenstücke zu Fahrzeugen und Anlagen, jedes in einem eigenen Namensraum: die Sonderdauern des § 8 EStG (Firmenwert, Neu- und Gebrauchtfahrzeug), die degressive Absetzung und das geringwertige Wirtschaftsgut (§§ 7, 13 EStG), die Angemessenheitsgrenze für Pkw (PKW-Angemessenheitsverordnung), das pauschale Kilometergeld (KmGV, Sätze aus § 10 RGV), den Sachbezug für das Firmenfahrzeug (Sachbezugswerteverordnung § 4) und die Inlandsdienstreise (§ 26 Z 4 EStG). Jeder Rechenschritt, dessen Ausgang mehr als zwei Gründe haben kann, liefert einen eigenen Ergebnistyp statt `none`.

Die Sätze des Kilometergeldes (50 Cent für den Pkw, 25 Cent für Kraftrad, Moped und Fahrrad) stehen in § 10 Abs 3 und 5 RGV und sind hier als benannte Konstanten mit Quelle geführt; `Arbeitgeberleistungen` führt dieselben Sätze als Parameter für den steuerfreien Arbeitgeberersatz.

## Rechtsprechung

VwGH 98/14/0165 (ECLI:AT:VWGH:2004:1998140165.X03) zur Luxustangente bei Gebrauchtfahrzeugen und 2006/15/0169 (ECLI:AT:VWGH:2008:2006150169.X01) zum Anschaffungszeitpunkt sind nur Kontext. Der höhere Gebrauchtpreis bleibt offen.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004570/p7/abs1, 10004570/p7/abs1a/satz1, 10004570/p7/abs1a/satz2, 10004570/p7/abs1a/z2, 10004570/p7/abs3: Die lineare Absetzung selbst, die Höchstgrenze des Prozentsatzes im Satzbau (sie steckt in `degressiverSatzZulaessig`), der Übergang zur linearen Absetzung und die Anlagekartei stehen in `AbsetzungAbnutzung`.
@nicht-modelliert 10004570/p8/abs1, 10004570/p8/abs1a, 10004570/p8/abs2, 10004570/p8/abs4, 10004570/p8/abs5: Die übrigen Absätze des § 8 (Sonderformen der Absetzung) sind nicht Gegenstand dieses Moduls.
@nicht-modelliert 10004570/p8/abs6/z1/satz3, 10004570/p8/abs6/z1/satz4, 10004570/p8/abs6/z1/satz5, 10004570/p8/abs6/z2: Die höhere Absetzung beim Ausscheiden, die Verordnungsermächtigung und der Leasing-Aktivposten stehen in `Fahrzeugabgrenzung`.
@nicht-modelliert 10004570/p13/t1/satz2: Die Unabhängigkeit von der unternehmensrechtlichen Behandlung ist keine Rechenfolge.
@nicht-modelliert 10004570/p26/z1, 10004570/p26/z2, 10004570/p26/z3, 10004570/p26/z5, 10004570/p26/z6, 10004570/p26/z7, 10004570/p26/z8, 10004570/p26/z9: Die übrigen Ziffern des § 26 stehen in `Arbeitgeberleistungen`.
@nicht-modelliert 10004570/p26/z4/satz1, 10004570/p26/z4/satz2, 10004570/p26/z4/strich1, 10004570/p26/z4/strich2, 10004570/p26/z4/s1, 10004570/p26/z4/lita, 10004570/p26/z4/litd, 10004570/p26/z4/lite, 10004570/p26/z4/litf: Der Begriff der Dienstreise, das Kilometergeld des Arbeitgebers, die Auslandsdienstreise und die Verordnungsermächtigung stehen in `Arbeitgeberleistungen` oder werden nicht gerechnet.
@nicht-modelliert 20012716/p1: Der Verweis auf die Sätze der Reisegebührenvorschrift ist als Konstante mit den Quellen RGV § 10 Abs 3 und 5 geführt (`satzCent`).
@nicht-modelliert 20012716/p2/abs1, 20012716/p2/abs2/satz1: Die Nachweisform und die Verlässlichkeit der Aufzeichnung werden extern festgestellt (Wertung).
@nicht-modelliert 20012716/p3: Der Ausschluss weiterer Aufwendungen für dieselben Fahrten ist nur für die Absetzung für Abnutzung als `afaNeben` gerechnet; Fahrten zwischen Wohnung und Arbeitsstätte sind nicht Eingabe.
@nicht-modelliert 10008156/p10/abs1, 10008156/p10/abs2, 10008156/p10/abs2a, 10008156/p10/abs4, 10008156/p10/abs6, 10008156/p10/abs8: Der Anspruch der Bundesbediensteten, die Mitbeförderung, das dienstliche Interesse und die Ausschlüsse betreffen nicht die Höhe der Sätze.
@nicht-modelliert 20003797/p4: Die erstmalige Anwendung ab der Veranlagung 2004 ist als Zeitraumgrenze `zeitraumOffen` geführt.
@nicht-modelliert 20001641/p4/abs1/z1, 20001641/p4/abs1/z4, 20001641/p4/abs1/s1, 20001641/p4/abs3, 20001641/p4/abs4, 20001641/p4/abs5, 20001641/p4/abs6, 20001641/p4/abs6a, 20001641/p4/abs7: Die Anschaffungskosten sind Eingabe (mit Sonderausstattung), der Messwert nach Z 4 ist Eingabe; Fahrtenbuch, Gebrauchtwagen, Leasing, Vorführwagen, wechselnde Fahrzeuge und Kostenbeiträge sind nicht modelliert.
@nicht-modelliert 20001641/p8/abs1, 20001641/p8/abs2, 20001641/p8/abs3, 20001641/p8/abs4, 20001641/p8/abs5, 20001641/p8/abs6, 20001641/p8/abs7, 20001641/p8/abs8/z2/lita, 20001641/p8/abs8/z2a, 20001641/p8/abs8/z3, 20001641/p8/abs9, 20001641/p8/abs10, 20001641/p8/abs11, 20001641/p8/abs12: Die älteren Anwendungsbestimmungen betreffen andere Bestimmungen der Verordnung oder Erstzulassungen vor dem 1. April 2020 (außerhalb des Modells).

## Befunde

* **Annahme** (`co2Grenze`) — Sachbezugswerteverordnung § 4 Abs 1 Z 2 lit a. Der Wortlaut nennt die Verringerung um jährlich 3 Gramm nur bis zum Kalenderjahr 2025 (126 Gramm). Für Erstzulassungen ab 2026 schreibt das Modell diesen Wert fort; der Text sagt dazu nichts Eigenes.
* **Modellgrenze** (`monat`) — Sachbezugswerteverordnung § 8 Abs 8 Z 2 lit b. Fehlt für ein nach dem 31. März 2020 zugelassenes Fahrzeug der WLTP- oder WMTC-Wert, gilt weiterhin die ältere Fassung des § 4 Abs 1; diese ist nicht modelliert (Ergebnis `altfassung`). Erstzulassungen bis 2020 und Lohnzahlungszeiträume vor 2026 liegen außerhalb des Modells.
* **Lesart** (`GwgLesart`) — EStG § 13 und § 124b Z 342 und 387. Welches Wirtschaftsjahr für die Grenze von 800 Euro (bis 2022) oder 1 000 Euro (ab 2023) entscheidet, ist nach dem Wortlaut offen: das der Anschaffung oder das der Verausgabung (§ 13 Satz 3). Die Lesart ist Eingabe; sie wirkt nur, wenn Anschaffungs- und Verausgabungsjahr verschieden sind. Ab dem Wirtschaftsjahr 2023 stimmt die Grenze mit `geringwertigesWirtschaftsgut` in `AbsetzungAbnutzung` überein.
* **Lesart** (`NaechtigungLesart`) — EStG § 26 Z 4 lit c. Der Wortlaut knüpft das Nächtigungsgeld nur an die Bedingung, dass keine höheren Kosten nachgewiesen werden. Dass bei vom Arbeitgeber gestellter Unterkunft kein Nächtigungsgeld zusteht, steht nicht im Gesetz; die Lesart ist Eingabe.
* **Annahme** (`jahresCent`) — KmGV §§ 3 bis 5. Gemischte Fahrzeuge (Pkw und Motorrad) über der gemeinsamen Grenze von 30 000 Kilometern bleiben ohne Auswahl offen (`auswahlOffen`). Wie ein steuerfreier Arbeitgeberersatz das Kilometergeld kürzt, wird nicht gerechnet (`ersatzNichtGerechnet`); die Tages- und Nächtigungsgelder der Dienstreise rechnet `dienstreiseInland`, nicht das Kilometergeld.
* **Annahme** (`betrag`) — EStG § 7 Abs 1a und § 124b Z 356. Die steuerlich zulässige Kostenbasis ist vorzugeben. Die Funktion verbindet den Pkw-Grenzbetrag und den Vorsteuerabzug nicht automatisch mit der Absetzung für Abnutzung.
* **Modellgrenze** (`fahrzeug`) — Die Quote für Leasing und Miete bestimmt keinen Aktivposten nach EStG § 8 Abs 6 Z 2 (siehe `Fahrzeugabgrenzung`). Die Mindestdauer für Neufahrzeuge ist eine eigene Prüfung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wortlautfrage** (`gebrauchtCent`) — PKW-AngemessenheitsVO §§ 1–2. Gilt bei Kauf innerhalb von 60 Monaten zusätzlich die absolute Grenze? Bei 39.000 Euro rabattiertem Neupreis und 42.000 Euro Kaufpreis ergibt die reine Verhältnisrechnung 42.000 Euro, mit zusätzlicher Deckelung 40.000 Euro. Für diese Konstellation gibt die Berechnung keinen eindeutigen Betrag zurück.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 298 Mutanten, 285 gültig, 276 getötet, 9 überlebt, 13 ungültig (Fehler in einer Definition). Die neun Überlebenden sind gleichwertig oder betreffen nur Testdaten: Vertauschte Faktoren in `degressivJahrCent` (die Multiplikation ist vertauschbar); Inbetriebnahmemonat 11/12/13 in `lauf` (die Halbjahresregel gibt für die Monate 7 bis 12 dasselbe); Tag und Kosten in den Testwerten `neu` und `juni`; `naechtigungInlandGrenzeCent 0` gegen `1` (wegen `max 1700 n` gleich); die Lesart in `bilanzGWG` (Anschaffung und Zahlung fallen dort zusammen). Sätze ohne brechenden Mutanten: `firmenwert_nur_land_forst_gewerbe`, `gwg_lesart_nur_bei_jahreswechsel` (reine Fallunterscheidungen über Eingabetypen). Definitionen ohne Killer: keine; `massgeblichesJahr` hat keinen gültigen Mutanten.

## Nicht modelliert

* Leasing-Aktivposten (siehe `Fahrzeugabgrenzung`), Vorsteuergrenzen für Elektrofahrzeuge, Methodenwechsel der Absetzung, abweichende Wirtschaftsjahre, Fahrtenbuch und Gebrauchtwagen beim Sachbezug.
-/
-- Modultabelle: Abschreibung, Kilometergeld und Fahrzeugkosten | `firmenwert_nur_land_forst_gewerbe`, `firmenwert_verteilt_gleichmaessig`, `pkwDauerUntergrenze`, `degressiv_nur_wenn_zulaessig`, `elektro_hoechstens_zehn_prozent`, `gwg_grenze_ab_2023_wie_grundmodul`, `gwg_lesart_nur_bei_jahreswechsel`, `pkw_anteil_hoechstens_grenze`, `luxustangenteBeiGebrauchtkauf`, `kilometergeld_nur_wenn`, `kilometer_deckel`, `nachweis_nur_wenn_vollstaendig`, `kilometergeld_schliesst_afa_aus`, `co2_grenze_sinkt_um_drei`, `wenig_privatfahrten_halbiert`, `sachbezug_hoechstens_960_euro`, `nachtgeld_hoechstens_17_euro`, `gestellte_unterkunft_nach_lesart`

/- EStG § 8 Abs. 3 und Abs. 6 Z 1 Satz 1 und 2, RIS 10004570, 20.12.2026.
   Nur im Rechtsstand 2026, ohne Altfälle (§ 114 Abs. 3, § 124a Z 2).
   Jahresbetrag vor § 7 Abs. 2, Centdivision wie linearJahrCent abgerundet.
   Nur entgeltlich erworbener Firmenwert, keine Altbestände. Die Fahrzeugprüfung
   betrifft neue Pkw/Kombi im Anlagevermögen, keine Leasing-, Ausscheidens- oder Gebrauchtfälle.
   Fahrzeugklassifikation vorab geklärt, Verordnungsermächtigung nicht modelliert. -/
namespace AustrianLawLean.EStG.Sonderdauer
open AbsetzungAbnutzung

inductive Betrieb where
  | landForst | gewerbe | sonstiger

/-- Ergebnis der Firmenwertabsetzung. -/
inductive Firmenwert where
  /-- Kein land- und forstwirtschaftlicher Betrieb und kein Gewerbebetrieb: die Sonderdauer gilt nicht. -/
  | keineSonderdauer
  /-- Jahresbetrag in Cent bei gleichmäßiger Verteilung auf fünfzehn Jahre. -/
  | jahrCent (cent : Nat)
  deriving DecidableEq, Repr

/-- Der Firmenwert land- und forstwirtschaftlicher Betriebe und von Gewerbebetrieben wird gleichmäßig auf fünfzehn Jahre verteilt.
    @key 10004570/p8/abs3 -/
def firmenwert (art : Betrieb) (kostenCent : Nat) : Firmenwert :=
  match art with
  | .sonstiger => .keineSonderdauer
  | _ => .jahrCent (linearJahrCent kostenCent 15)

/-- Die Sonderdauer von fünfzehn Jahren gibt es nur für land- und forstwirtschaftliche Betriebe und Gewerbebetriebe. -/
theorem firmenwert_nur_land_forst_gewerbe (art : Betrieb) (k n : Nat)
    (h : firmenwert art k = .jahrCent n) : art ≠ .sonstiger := by
  intro e
  subst e
  simp [firmenwert] at h

/-- Fünfzehn Jahresbeträge ergeben die Kosten bis auf den Rest der Centdivision (weniger als 15 Cent). -/
theorem firmenwert_verteilt_gleichmaessig (art : Betrieb) (k n : Nat)
    (h : firmenwert art k = .jahrCent n) : 15 * n + k % 15 = k := by
  cases art <;> simp [firmenwert] at h <;> (subst h; exact linear_summe k 15 (by decide))

inductive Grenze where
  | ungueltig | ausgenommen | unterschritten | eingehalten
  deriving DecidableEq

/-- Nur die Achtjahresuntergrenze, keine Aussage über die angemessene Dauer.
    Anteil in Basispunkten, nur gewerbliche Personenbeförderung.
    @key 10004570/p8/abs6/z1/satz1 -/
def neuPkw (monate : Nat) (fahrschule : Bool) (anteil : Nat) : Grenze :=
  if anteil > 10000 || monate = 0 then .ungueltig
  else if fahrschule || decide (8000 ≤ anteil) then .ausgenommen
  else if monate < 96 then .unterschritten else .eingehalten

/-- Ein Neufahrzeug außerhalb der Ausnahmen unterschreitet die Untergrenze genau dann, wenn die Dauer unter 96 Monaten liegt. -/
theorem pkwDauerUntergrenze (m : Nat) (a : Nat) (hm : 0 < m) (h : a < 8000) :
    neuPkw m false a = .unterschritten ↔ m < 96 := by
  simp [neuPkw, Nat.not_le.mpr h, Nat.ne_of_gt hm, show ¬ a > 10000 by omega]

example : firmenwert .gewerbe 15000000 = .jahrCent 1000000 ∧ firmenwert .sonstiger 100 = .keineSonderdauer ∧
    neuPkw 96 false 10001 = .ungueltig ∧ neuPkw 0 false 0 = .ungueltig ∧
    neuPkw 95 false 7999 = .unterschritten ∧ neuPkw 96 false 7999 = .eingehalten ∧
    neuPkw 84 false 8000 = .ausgenommen ∧ neuPkw 60 true 0 = .ausgenommen := by decide
end AustrianLawLean.EStG.Sonderdauer

/- RIS 10004570 §§ 7, 13, 124b Z 342, 356 und 387. Fassung 20.12.2026
   sowie § 13 vom 31.12.2022 und vom 1.6.2021. Alle Beträge in Cent wie im Grundmodul.
   Nur Kalenderwirtschaftsjahre, Inbetriebnahme im Anschaffungsjahr,
   durchgehende Nutzung ab Inbetriebnahme, danach volle Jahre, kein Methodenwechsel. -/
namespace AustrianLawLean.EStG.AnlagenErgaenzung
open AbsetzungAbnutzung AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

structure Anlage where
  gut : Wirtschaftsgut
  anschaffung : Datum
  inbetriebnahme : Datum
  kosten : Nat -- bereits steuerlich zulässige Bemessungsgrundlage
  prozent : Nat
  elektrizitaetsunternehmen : Bool
  ugbVoraussetzungen : Wertung

/-- Der anzuwendende Prozentsatz im Jahr. Für Elektrizitätsunternehmen gilt für Güter, die nach dem 30. Juni 2020 und vor dem
    1. Jänner 2026 angeschafft wurden, in den Wirtschaftsjahren 2027 bis 2029 höchstens 10 Prozent.
    @key 10004570/p124b/z356/satz3 -/
def satz (a : Anlage) (jahr : Nat) : Nat :=
  if a.elektrizitaetsunternehmen && a.anschaffung.jahr < 2026 && 2027 ≤ jahr && jahr ≤ 2029
  then min a.prozent 10 else a.prozent

/-- Restbuchwert und Jahresbetrag nach `n` Jahren. Das erste Jahr folgt der Halbjahresregel (§ 7 Abs 2) mit den Monaten ab
    der Inbetriebnahme. Der Jahresbetrag ist nie größer als der Restbuchwert, daher ohne abgeschnittene Subtraktion. -/
private def lauf (a : Anlage) : Nat → Nat × Nat
  | 0 =>
    let voll := degressivJahrCent a.kosten (satz a a.anschaffung.jahr)
    let afa := min (jahresbetragImNutzungsjahrCent voll (13 - min a.inbetriebnahme.monat 12)) a.kosten
    (a.kosten - afa, afa)
  | n+1 =>
    let rest := (lauf a n).1
    let afa := min (degressivJahrCent rest (satz a (a.anschaffung.jahr+n+1))) rest
    (rest - afa, afa)

/-- Ausgang der degressiven Absetzung. Jeder Grund für „kein Betrag“ ist ein eigener Fall. -/
inductive Degressiv where
  /-- Ungültiges Datum, Inbetriebnahme vor der Anschaffung oder ein Jahr vor der Anschaffung. -/
  | eingabeUngueltig
  /-- Anschaffung vor dem 1. Juli 2020 oder Inbetriebnahme in einem späteren Jahr: nicht im Modell. -/
  | ausserhalbModell
  /-- Der Prozentsatz ist null oder über 30. -/
  | prozentUnzulaessig
  /-- Das Wirtschaftsgut ist von der degressiven Absetzung ausgenommen. -/
  | gutSchliesstAus
  /-- Die Zuordnung des Wirtschaftsguts (unkörperlich, Bereich) ist offen. -/
  | gutOffen
  /-- Die unternehmensrechtliche Abschreibung stimmt nicht überein (ab 2023 nötig). -/
  | ugbFehlt
  /-- Die unternehmensrechtliche Voraussetzung ist offen. -/
  | ugbOffen
  /-- Jahresbetrag in Cent. -/
  | betrag (cent : Nat)
  deriving DecidableEq, Repr

/-- Die degressive Absetzung im `jahr`. Bei Gütern ab 2023 muss die UGB-Voraussetzung vorliegen, außer bei Elektrizitätsunternehmen
    und Gütern vor 2026 (§ 124b Z 356 Satz 2).

    Annahme — EStG § 7. Die steuerlich zulässige Kostenbasis ist vorzugeben. Die Funktion verbindet
    den Pkw-Grenzbetrag und den Vorsteuerabzug nicht automatisch mit der Absetzung für Abnutzung.
    @key 10004570/p7/abs1a/satz1, 10004570/p7/abs1a/z1, 10004570/p7/abs2, 10004570/p124b/z356/satz1, 10004570/p124b/z356/satz2 -/
def betrag (a : Anlage) (jahr : Nat) : Degressiv :=
  let d := a.anschaffung
  if !(d.gueltig && a.inbetriebnahme.gueltig && d.le a.inbetriebnahme && d.jahr ≤ jahr) then .eingabeUngueltig
  else if d.jahr != a.inbetriebnahme.jahr || !(Datum.lt ⟨2020,6,30⟩ d) then .ausserhalbModell
  else if !degressiverSatzZulaessig a.prozent then .prozentUnzulaessig
  else match degressivMoeglich a.gut with
    | .nein => .gutSchliesstAus
    | .offen => .gutOffen
    | .ja =>
      if d.jahr < 2023 || (a.elektrizitaetsunternehmen && d.jahr < 2026) then .betrag (lauf a (jahr - d.jahr)).2
      else match a.ugbVoraussetzungen with
        | .ja => .betrag (lauf a (jahr - d.jahr)).2
        | .nein => .ugbFehlt
        | .offen => .ugbOffen

/-- Nur wenn der Prozentsatz zulässig ist, das Gut nicht ausgeschlossen ist, die Anschaffung nach dem 30. Juni 2020 liegt und ab 2023
    (außer bei Elektrizitätsunternehmen vor 2026) die UGB-Voraussetzung gegeben ist, gibt es einen Betrag. -/
theorem degressiv_nur_wenn_zulaessig (a : Anlage) (j c : Nat) (h : betrag a j = .betrag c) :
    degressiverSatzZulaessig a.prozent = true ∧ degressivMoeglich a.gut = .ja ∧
      Datum.lt ⟨2020,6,30⟩ a.anschaffung = true ∧
      (2023 ≤ a.anschaffung.jahr → (a.elektrizitaetsunternehmen = false ∨ 2026 ≤ a.anschaffung.jahr) →
        a.ugbVoraussetzungen = .ja) := by
  simp only [betrag] at h
  by_cases c1 : (!(a.anschaffung.gueltig && a.inbetriebnahme.gueltig && a.anschaffung.le a.inbetriebnahme &&
      decide (a.anschaffung.jahr ≤ j))) = true
  · simp [c1] at h
  · by_cases c2 : (a.anschaffung.jahr != a.inbetriebnahme.jahr || !Datum.lt ⟨2020,6,30⟩ a.anschaffung) = true
    · simp [c1, c2] at h
    · by_cases c3 : (!degressiverSatzZulaessig a.prozent) = true
      · simp [c1, c2, c3] at h
      · have hz : degressiverSatzZulaessig a.prozent = true := by simpa using c3
        have hd : Datum.lt ⟨2020,6,30⟩ a.anschaffung = true := by
          simp only [Bool.or_eq_true, Bool.not_eq_true', not_or] at c2
          simpa using c2.2
        cases hg : degressivMoeglich a.gut with
        | nein => simp [c1, c2, c3, hg] at h
        | offen => simp [c1, c2, c3, hg] at h
        | ja =>
          refine ⟨hz, rfl, hd, ?_⟩
          intro h23 hel
          by_cases c4 : (decide (a.anschaffung.jahr < 2023) ||
              (a.elektrizitaetsunternehmen && decide (a.anschaffung.jahr < 2026))) = true
          · exfalso
            simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at c4
            rcases c4 with c4 | ⟨he, c4⟩
            · omega
            · rcases hel with hel | hel
              · simp [hel] at he
              · omega
          · cases hu : a.ugbVoraussetzungen with
            | ja => rfl
            | nein => simp [c1, c2, c3, hg, c4, hu] at h
            | offen => simp [c1, c2, c3, hg, c4, hu] at h

/-- Für ein Elektrizitätsunternehmen mit Anschaffung nach dem 30. Juni 2020 und vor 2026 liegt der Satz in den Wirtschaftsjahren
    2027 bis 2029 bei höchstens 10 Prozent. -/
theorem elektro_hoechstens_zehn_prozent (a : Anlage) (j : Nat) (he : a.elektrizitaetsunternehmen = true)
    (ha : a.anschaffung.jahr < 2026) (h1 : 2027 ≤ j) (h2 : j ≤ 2029) : satz a j ≤ 10 := by
  simp [satz, he, ha, h1, h2, Nat.min_le_right]

private def neu : Anlage := ⟨musterNeuesGut, ⟨2025,7,1⟩,⟨2025,7,1⟩,10000000,30,false,.ja⟩

private def juni := {neu with anschaffung := ⟨2025,6,30⟩}
example : betrag {juni with inbetriebnahme := ⟨2025,6,30⟩} 2025 = .betrag 3000000 ∧
    betrag juni 2025 = .betrag 1500000 ∧
    betrag {neu with inbetriebnahme := ⟨2025,6,30⟩} 2025 = .eingabeUngueltig ∧
    betrag neu 2025 = .betrag 1500000 ∧ betrag neu 2026 = .betrag 2550000 ∧
    betrag neu 2024 = .eingabeUngueltig ∧
    betrag { neu with prozent := 31 } 2025 = .prozentUnzulaessig ∧
    betrag { neu with prozent := 250 } 2025 = .prozentUnzulaessig ∧
    betrag { neu with ugbVoraussetzungen := .offen } 2025 = .ugbOffen ∧
    betrag { neu with ugbVoraussetzungen := .nein } 2025 = .ugbFehlt ∧
    betrag { neu with gut := { musterNeuesGut with gebraucht := true } } 2025 = .gutSchliesstAus ∧
    betrag { neu with gut := { musterNeuesGut with unkoerperlich := true } } 2025 = .gutOffen ∧
    betrag { neu with anschaffung := ⟨2020,6,30⟩, inbetriebnahme := ⟨2020,6,30⟩ } 2020 = .ausserhalbModell ∧
    betrag { neu with anschaffung := ⟨2022,7,1⟩, inbetriebnahme := ⟨2022,7,1⟩, ugbVoraussetzungen := .nein } 2022 = .betrag 1500000 ∧
    betrag { neu with elektrizitaetsunternehmen := true } 2027 = .betrag 595000 ∧
    satz { neu with elektrizitaetsunternehmen := true } 2029 = 10 ∧
    satz { neu with elektrizitaetsunternehmen := true } 2030 = 30 := by decide

/-- Bezug der Grenze für das geringwertige Wirtschaftsgut: Nach § 124b Z 387 Satz 2 gilt die neue Grenze für Einkünfte nach
    § 2 Abs 3 Z 1 bis 3 erstmals für Wirtschaftsjahre, die nach dem 31. Dezember 2022 beginnen. Ob das Wirtschaftsjahr der Anschaffung oder das der Verausgabung (§ 13 Satz 3) maßgeblich
    ist, sagt der Text nicht. -/
inductive GwgLesart where
  | anschaffungsjahr
  | verausgabungsjahr
  deriving DecidableEq, Repr

/-- Das für die Grenze maßgebliche Jahr nach der Lesart. -/
def massgeblichesJahr (l : GwgLesart) (anschaffungsjahr verausgabung : Nat) : Nat :=
  match l with
  | .anschaffungsjahr => anschaffungsjahr
  | .verausgabungsjahr => verausgabung

/-- Grenze in Cent: 800 Euro für Wirtschaftsjahre bis 2022, 1 000 Euro ab 2023.
    @key 10004570/p13/t1/satz1, 10004570/p124b/z342, 10004570/p124b/z387/satz1, 10004570/p124b/z387/satz2 -/
def grenzeCent (jahr : Nat) : Nat := if jahr < 2023 then 80000 else 100000

/-- Ab dem Wirtschaftsjahr 2023 stimmt die Grenze mit dem Grundmodul `geringwertigesWirtschaftsgut` überein. -/
theorem gwg_grenze_ab_2023_wie_grundmodul (k j : Nat) (u : Bool) (h : 2023 ≤ j) :
    (decide (k ≤ grenzeCent j) && !u) = geringwertigesWirtschaftsgut k u := by
  simp [grenzeCent, geringwertigesWirtschaftsgut, Nat.not_lt.mpr h]

/-- Ausgang der Sofortabsetzung. -/
inductive Sofort where
  /-- Keine Teile eingegeben oder Zahlung vor der Anschaffung. -/
  | eingabeUngueltig
  /-- Das maßgebliche Wirtschaftsjahr liegt vor 2020: die frühere Grenze von 400 Euro ist nicht modelliert. -/
  | ausserhalbModell
  /-- Ob die Teile eine Einheit bilden, ist offen (Satz 4). -/
  | einheitOffen
  /-- Sofort absetzbarer Betrag in Cent (null, wenn keine Voraussetzung oder kein Teil unter der Grenze liegt). -/
  | betrag (cent : Nat)
  deriving DecidableEq, Repr

/-- Nur § 4 Abs. 3, voller Kaufpreis in einer Zahlung. Eigenschaften und
    Wahlrecht gelten einheitlich für alle eingegebenen Teile. Die Grenze
    richtet sich nach dem Wirtschaftsjahr, das die Lesart bestimmt.
    @key 10004570/p13/t1/satz3, 10004570/p13/t1/satz4, 10004570/p13/t1/satz5 -/
def sofort (l : GwgLesart) (teile : List Nat) (einheit : Wertung)
    (abnutzbareAnlage zurEntgeltlichenUeberlassungBestimmt gewaehlt : Bool)
    (anschaffungsjahr zahlung jahr : Nat) : Sofort :=
  if teile.isEmpty || zahlung < anschaffungsjahr then .eingabeUngueltig
  else if massgeblichesJahr l anschaffungsjahr zahlung < 2020 then .ausserhalbModell
  else match kostenDesGuts teile einheit with
    | none => .einheitOffen
    | some gueter =>
      if abnutzbareAnlage && gewaehlt && !zurEntgeltlichenUeberlassungBestimmt && zahlung == jahr
      then .betrag ((gueter.filter (· ≤ grenzeCent (massgeblichesJahr l anschaffungsjahr zahlung))).sum)
      else .betrag 0

/-- Die Lesart wirkt nur, wenn Anschaffungs- und Verausgabungsjahr verschieden sind. -/
theorem gwg_lesart_nur_bei_jahreswechsel (l1 l2 : GwgLesart) (teile : List Nat) (e : Wertung)
    (a b c : Bool) (x z j : Nat) (h : x = z) :
    sofort l1 teile e a b c x z j = sofort l2 teile e a b c x z j := by
  subst h
  cases l1 <;> cases l2 <;> rfl

example : sofort .anschaffungsjahr [90000] .ja true false true 2022 2023 2023 = .betrag 0 ∧
    sofort .verausgabungsjahr [90000] .ja true false true 2022 2023 2023 = .betrag 90000 ∧
    sofort .anschaffungsjahr [80000] .ja true false true 2022 2022 2022 = .betrag 80000 ∧
    sofort .anschaffungsjahr [90000] .ja true false true 2023 2024 2024 = .betrag 90000 ∧
    sofort .anschaffungsjahr [60000,60000] .ja true false true 2023 2024 2024 = .betrag 0 ∧
    sofort .anschaffungsjahr [60000,60000] .nein true false true 2023 2024 2024 = .betrag 120000 ∧
    sofort .anschaffungsjahr [60000,60000] .offen true false true 2023 2024 2024 = .einheitOffen ∧
    sofort .anschaffungsjahr [90000] .ja true false true 2019 2019 2019 = .ausserhalbModell ∧
    sofort .anschaffungsjahr [90000] .ja true false true 2024 2023 2024 = .eingabeUngueltig ∧
    sofort .anschaffungsjahr [90000] .ja true true true 2024 2024 2024 = .betrag 0 ∧
    sofort .anschaffungsjahr [] .ja true false true 2023 2024 2024 = .eingabeUngueltig ∧
    sofort .anschaffungsjahr [80001] .ja true false true 2022 2022 2022 = .betrag 0 ∧
    sofort .anschaffungsjahr [80000] .ja true false true 2020 2020 2020 = .betrag 80000 ∧
    sofort .anschaffungsjahr [80000] .ja true false true 2019 2020 2020 = .ausserhalbModell ∧
    sofort .verausgabungsjahr [80000] .ja true false true 2020 2019 2019 = .eingabeUngueltig := by decide
end AustrianLawLean.EStG.AnlagenErgaenzung

/- § 20 Abs. 1 Z 2 lit. b EStG 1988, § 12 Abs. 1 Z 2 KStG 1988,
   PKW-Angemessenheitsverordnung §§ 1, 4, RIS 20003797, 20.12.2026.
   Für angemessen nur neuer Pkw/Kombi im Anwendungsbereich der Verordnung, weder gebraucht
   noch geleast oder gemietet (§§ 2 und 3, auch keine Kurzzeitmiete).
   Die Einstufung für § 8 EStG und dessen Ausnahmen gelten nicht automatisch.
   Nur der Anschaffungsfall im selben Kalender- und Veranlagungsjahr.
   Keine Entscheidung zu Folgejahren, Vorsteuer, AfA oder Rundung. -/
namespace AustrianLawLean.EStG.PkwAngemessenheit

/-- Brutto einschließlich Umsatzsteuer und NoVA. Selbständig bewertbare Sonderausstattung gehört nicht zu den Anschaffungskosten
    (Satz 3) und ist deshalb keine Eingabe. -/
structure Kauf where
  fahrzeugCent : Nat
  unselbstaendigCent : Nat
  deriving DecidableEq, Repr

def basis (k : Kauf) := k.fahrzeugCent + k.unselbstaendigCent

/-- Höchstbetrag der angemessenen Anschaffungskosten in Cent: 34 000 Euro im Kalenderjahr 2004, 40 000 Euro ab 2005.
    @key 20003797/p1/t1/satz1 -/
def hoechstCent (jahr : Nat) : Nat := if jahr = 2004 then 3400000 else 4000000

inductive Ergebnis where
  | zeitraumOffen | basisNull
  /-- Anerkannter Anteil für anschaffungskostenabhängige Nutzungsaufwendungen
      als Zähler/Nenner, kein Kürzungsanteil. -/
  | anteil (anerkanntCent gesamtCent : Nat)
  deriving DecidableEq, Repr

/-- Angemessene Anschaffungskosten und der Anteil, in dem die Nutzungsaufwendungen anzuerkennen sind.
    @key 20003797/p1/t1/satz2, 20003797/p1/t1/satz3, 20003797/p1/t1/satz4 -/
def angemessen (anschaffungsjahr veranlagungsjahr : Nat) (k : Kauf) : Ergebnis :=
  if veranlagungsjahr < 2004 || anschaffungsjahr != veranlagungsjahr then .zeitraumOffen
  else if basis k = 0 then .basisNull
  else .anteil (min (basis k) (hoechstCent anschaffungsjahr)) (basis k)

/-- Der anerkannte Teil ist höchstens die Grenze und höchstens die Kosten; er ist kleiner als die Kosten nur, wenn er die Grenze erreicht. -/
theorem pkw_anteil_hoechstens_grenze (a v : Nat) (k : Kauf) (z n : Nat)
    (h : angemessen a v k = .anteil z n) :
    z ≤ hoechstCent a ∧ z ≤ n ∧ n = basis k ∧ (z < n → z = hoechstCent a) := by
  unfold angemessen at h
  split at h
  · cases h
  · split at h
    · cases h
    · cases h
      refine ⟨Nat.min_le_right _ _, Nat.min_le_left _ _, rfl, ?_⟩
      intro hlt
      simp only [Nat.min_def] at hlt ⊢
      split at hlt <;> split <;> omega

example : angemessen 2003 2004 ⟨4000000,0⟩ = .zeitraumOffen ∧
    angemessen 2004 2005 ⟨4000000,0⟩ = .zeitraumOffen ∧
    angemessen 2004 2004 ⟨3400001,0⟩ = .anteil 3400000 3400001 ∧
    angemessen 2005 2005 ⟨3400001,0⟩ = .anteil 3400001 3400001 ∧
    angemessen 2026 2026 ⟨0,0⟩ = .basisNull ∧
    angemessen 2026 2026 ⟨3999999,1⟩ = .anteil 4000000 4000000 ∧
    angemessen 2026 2026 ⟨3999999,2⟩ = .anteil 4000000 4000001 ∧
    angemessen 2003 2003 ⟨4000000,0⟩ = .zeitraumOffen := by decide
end AustrianLawLean.EStG.PkwAngemessenheit

namespace AustrianLawLean.Kilometer
open AustrianLawLean.Grundlagen.Wertung

/- KmGV §§ 1–5 (20012716), RGV § 10 (10008156), 2026.
   Ganze km je Jahreskategorie über alle Fahrzeuge, keine Mitfahrer, keine Pendelfahrten.
   Pro Wirtschaftsjahr bei Betrieb, sonst Kalenderjahr. § 3 schließt weitere
   AfA für dieselben pauschal abgegoltenen Fahrten aus. -/
inductive Fahrzeug where | pkw | motorradOderMoped | rad deriving DecidableEq
inductive Fall where | privatImBetrieb | betriebsvermoegen | beruflich deriving DecidableEq

/-- Kilometergeld je Kilometer in Cent: 50 für den Pkw, 25 für Kraftrad, Moped und Fahrrad (RGV § 10 Abs 3 und 5).
    @key 10008156/p10/abs3, 10008156/p10/abs5 -/
def satzCent (f : Fahrzeug) : Nat := if f == .pkw then 50 else 25

/-- Höchstens anzusetzende Kilometer im Jahr: 30 000, für das Fahrrad 3 000.
    @key 20012716/p4/abs2, 20012716/p4/abs3, 20012716/p5/abs1, 20012716/p5/abs2 -/
def grenzeKm (f : Fahrzeug) : Nat := if f == .rad then 3000 else 30000

/-- Kilometergeld eines Fahrzeugs in Cent, die Kilometer über der Grenze zählen nicht. -/
def kmCent (f : Fahrzeug) (km : Nat) : Nat := min km (grenzeKm f) * satzCent f

/-- Aufzeichnung nach § 2 Abs 2: Datum, Kilometerstand, Tageskilometer, Ausgangs- und Zielpunkt und Zweck müssen
    jedenfalls enthalten sein; ob die Aufzeichnung insgesamt eine verlässliche Beurteilung ermöglicht, ist eine Wertung.
    Ein fehlender Pflichtbestandteil entscheidet vor einer offenen Verlässlichkeit.
    @key 20012716/p2/abs2/strich1, 20012716/p2/abs2/strich2, 20012716/p2/abs2/strich3, 20012716/p2/abs2/strich4, 20012716/p2/abs2/strich5 -/
def nachweis (datum stand tagesKm vonBis zweck : Bool) (verlaesslich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (datum && stand && tagesKm && vonBis && zweck)) verlaesslich

/-- Eine Aufzeichnung ist nur dann ausreichend, wenn alle fünf Pflichtbestandteile enthalten sind („jedenfalls“, kein Umkehrschluss). -/
theorem nachweis_nur_wenn_vollstaendig (d s t v z : Bool) (w : Wertung) (h : nachweis d s t v z w = .ja) :
    d = true ∧ s = true ∧ t = true ∧ v = true ∧ z = true := by
  cases d <;> cases s <;> cases t <;> cases v <;> cases z <;> simp [nachweis, Wertung.ofBool, Wertung.und] at h ⊢

/-- Ausgang der Pauschale. Jeder Grund für „kein Betrag“ ist ein eigener Fall. -/
inductive Kilometergeld where
  /-- Das Fahrzeug gehört zum Betriebsvermögen: Die Pauschale ist nicht zulässig (§ 4 Abs 1). -/
  | betriebsvermoegen
  /-- Das Fahrzeug wird kostenlos gestellt, eigene Aufwendungen fehlen. -/
  | keineEigenenAufwendungen
  /-- Es gibt einen steuerfreien Ersatz; seine Anrechnung ist nicht gerechnet. -/
  | ersatzNichtGerechnet
  /-- Pkw und Kraftrad zusammen über der gemeinsamen Grenze: Welche Kilometer zählen, ist offen. -/
  | auswahlOffen
  /-- Die Aufzeichnung ist unvollständig oder nicht verlässlich. -/
  | nachweisFehlt
  /-- Ob die Aufzeichnung verlässlich ist, ist offen. -/
  | nachweisOffen
  /-- Kilometergeld in Cent. -/
  | cent (cent : Nat)
  deriving DecidableEq, Repr

/-- Pro Jahr einmal aufrufen. Bei gemischten Kfz oberhalb der gemeinsamen
    Grenze bleibt die Auswahl der Kilometer offen. Nur eigene Aufwendungen,
    kein steuerfreier Ersatz und kein kostenloses Firmenfahrzeug.

    Annahme — KmGV §§ 3–5. Gemischte Fahrzeuge über der gemeinsamen Grenze bleiben ohne Auswahl
    offen. Wie ein steuerfreier Arbeitgeberersatz das Kilometergeld kürzt, wird nicht gerechnet.
    @key 20012716/p4/abs1, 20012716/p4/abs2, 20012716/p4/abs3, 20012716/p5/abs1, 20012716/p5/abs2 -/
def jahresCent (art : Fall) (pkw motor rad : Nat) (nachweis : Wertung) (gratisFahrzeug : Bool)
    (steuerfreierErsatzCent : Nat) : Kilometergeld :=
  if art == .betriebsvermoegen then .betriebsvermoegen
  else if gratisFahrzeug then .keineEigenenAufwendungen
  else if steuerfreierErsatzCent > 0 then .ersatzNichtGerechnet
  else if pkw > 0 && motor > 0 && pkw + motor > 30000 then .auswahlOffen
  else if pkw + motor + rad = 0 then .cent 0
  else match nachweis with
    | .nein => .nachweisFehlt
    | .offen => .nachweisOffen
    | .ja => .cent (kmCent .pkw pkw + kmCent .motorradOderMoped motor + kmCent .rad rad)

/-- Ein Betrag ergibt sich nur außerhalb des Betriebsvermögens, ohne Gratisfahrzeug und ohne steuerfreien Ersatz, und bei gefahrenen
    Kilometern nur mit verlässlichem Nachweis. -/
theorem kilometergeld_nur_wenn (art : Fall) (pkw motor rad : Nat) (nw : Wertung) (g : Bool) (e n : Nat)
    (h : jahresCent art pkw motor rad nw g e = .cent n) :
    art ≠ .betriebsvermoegen ∧ g = false ∧ e = 0 ∧ (n = 0 ∨ nw = .ja) := by
  unfold jahresCent at h
  split at h
  · cases h
  · rename_i h1
    split at h
    · cases h
    · rename_i h2
      split at h
      · cases h
      · rename_i h3
        split at h
        · cases h
        · split at h
          · rename_i h5
            cases h
            refine ⟨?_, ?_, ?_, Or.inl rfl⟩
            · intro e'; subst e'; simp at h1
            · simpa using h2
            · simpa using h3
          · rename_i h5
            refine ⟨?_, ?_, ?_, ?_⟩
            · intro e'; subst e'; simp at h1
            · simpa using h2
            · simpa using h3
            · right
              split at h
              · cases h
              · cases h
              · rfl

/-- Der Deckel von 30 000 Kilometern beim Pkw (3 000 beim Fahrrad) begrenzt das Kilometergeld. -/
theorem kilometer_deckel (f : Fahrzeug) (km : Nat) : kmCent f km ≤ kmCent f (grenzeKm f) := by
  unfold kmCent
  have h : min km (grenzeKm f) ≤ min (grenzeKm f) (grenzeKm f) := by
    rw [Nat.min_self]
    exact Nat.min_le_right _ _
  exact Nat.mul_le_mul_right _ h

example : jahresCent .beruflich 40000 0 0 .ja false 0 = .cent 1500000 ∧
    jahresCent .beruflich 20000 20000 0 .ja false 0 = .auswahlOffen ∧
    jahresCent .beruflich 1000 0 0 .ja true 0 = .keineEigenenAufwendungen ∧
    jahresCent .beruflich 1000 0 0 .ja false 50000 = .ersatzNichtGerechnet ∧
    jahresCent .betriebsvermoegen 1000 0 0 .ja false 0 = .betriebsvermoegen ∧
    jahresCent .beruflich 1000 0 0 .nein false 0 = .nachweisFehlt ∧
    jahresCent .beruflich 1000 0 0 .offen false 0 = .nachweisOffen ∧
    jahresCent .beruflich 0 0 0 .nein false 0 = .cent 0 ∧
    jahresCent .privatImBetrieb 0 1000 3001 .ja false 0 = .cent (25000 + 75000) ∧
    jahresCent .privatImBetrieb 1 30000 0 .ja false 0 = .auswahlOffen ∧
    jahresCent .privatImBetrieb 30000 1 0 .ja false 0 = .auswahlOffen ∧
    jahresCent .privatImBetrieb 29999 2 0 .ja false 0 = .auswahlOffen ∧
    jahresCent .privatImBetrieb 29999 1 0 .ja false 0 = .cent 1499975 ∧
    jahresCent .privatImBetrieb 0 30001 0 .ja false 0 = .cent 750000 ∧
    jahresCent .privatImBetrieb 1 1 0 .nein false 0 = .nachweisFehlt := by decide

example : kmCent .pkw 30001 = 1500000 ∧
  kmCent .rad 3001 = 75000 ∧
  kmCent .motorradOderMoped 1 = 25 ∧
  kmCent .rad 0 = 0 := by decide

/-- Wenn Kilometergeld (über null) angesetzt wird, gilt die Absetzung für Abnutzung für dieselben Fahrten als abgegolten (§ 3 Strich 1):
    Es bleibt nichts zusätzlich absetzbar. Sonst bleibt die Absetzung für Abnutzung unberührt.
    @key 20012716/p3/t1/satz1, 20012716/p3/strich1 -/
def afaNeben (km : Kilometergeld) (afaFuerDieselbenFahrtenCent : Nat) : Nat :=
  match km with
  | .cent n => if n = 0 then afaFuerDieselbenFahrtenCent else 0
  | _ => afaFuerDieselbenFahrtenCent

/-- Mit angesetztem Kilometergeld ist keine zusätzliche Absetzung für Abnutzung für dieselben Fahrten möglich; ohne Kilometergeld bleibt sie voll. -/
theorem kilometergeld_schliesst_afa_aus (km : Kilometergeld) (a : Nat) :
    (∀ n, km = .cent n → 0 < n → afaNeben km a = 0) ∧ ((∀ n, km ≠ .cent n) → afaNeben km a = a) := by
  constructor
  · intro n h hn
    subst h
    simp [afaNeben, Nat.ne_of_gt hn]
  · intro h
    cases km <;> simp [afaNeben] at * <;> exact absurd rfl (h _)

example : afaNeben (.cent 0) 5 = 5 ∧ afaNeben (.cent 1) 5 = 0 ∧ afaNeben .nachweisFehlt 5 = 5 ∧
    afaNeben .betriebsvermoegen 5 = 5 := by decide
end AustrianLawLean.Kilometer

namespace AustrianLawLean.Sachbezug

/- SachbezugswerteVO 20001641 § 4 Abs. 1–2, § 8 Abs. 8 und 13. Fassung vom 1.6.2026
   (Z 3 Wert null) und 20.12.2026 (Z 3 ab 2027). Einzelner Neuwagen ab Erstzulassung 2021, ganzjährig.
   Nur WLTP/WMTC nach § 8 Abs. 8 Z 1. Altfassung nach Z 2 ausgeschlossen.
   Privatnutzung möglich. Keine Kostenbeiträge, kein Mini-Sachbezug.
   AK inkl. USt und NoVA in Cent, ohne Angemessenheitskürzung nach PKW-AngemessenheitsVO. -/
structure BruchCent where
  achtzigtausendstel : Nat
  deriving DecidableEq, Repr

/-- Messwert des Fahrzeugs: der WLTP- oder WMTC-Wert in Gramm je Kilometer oder kein Wert. Ein Wert von 0 Gramm ist ein eigener
    Fall (Z 3), kein fehlender Wert. -/
inductive Emission where
  | keinWert
  | gramm (g : Nat)
  deriving DecidableEq, Repr

/-- Grenze der Emission in Gramm je Kilometer nach dem Jahr der Erstzulassung: 141 im Jahr 2020, danach bis 2025 jährlich 3 Gramm weniger,
    ab 2026 der Wert von 2025 (Annahme).
    @key 20001641/p4/abs1/z2 -/
def co2Grenze (erstjahr : Nat) : Nat := 141 - 3 * (min erstjahr 2025 - 2020)

/-- Von 2021 bis 2025 sinkt die Grenze jährlich um 3 Gramm. -/
theorem co2_grenze_sinkt_um_drei (j : Nat) (h1 : 2021 ≤ j) (h2 : j ≤ 2025) :
    co2Grenze j + 3 = co2Grenze (j - 1) := by
  unfold co2Grenze
  omega

/-- Ausgang des monatlichen Sachbezugs. -/
inductive Sachbezugswert where
  /-- Anschaffungskosten null oder Erstzulassung nach dem Lohnzahlungszeitraum. -/
  | eingabeUngueltig
  /-- Lohnzahlungszeitraum vor 2026 oder Erstzulassung vor 2021: nicht im Modell. -/
  | ausserhalbModell
  /-- Kein WLTP- oder WMTC-Wert nach dem 31. März 2020: Die ältere Fassung gilt (§ 8 Abs 8 Z 2 lit b), nicht modelliert. -/
  | altfassung
  /-- Monatlicher Sachbezug als Bruchteil in Cent (Nenner 80 000). -/
  | wert (b : BruchCent)
  deriving DecidableEq, Repr

/-- Satz je Anschaffungskosten in Achtzigtausendsteln für den halben Sachbezug (Abs 2); verdoppelt ergibt er den vollen Wert nach
    Z 1 (2 %), Z 2 (1,5 %) oder Z 3 (0 %, ab 2027 0,375 %, ab 2028 0,625 %).
    @key 20001641/p4/abs1/z2, 20001641/p4/abs1/z3 -/
def satzAchtzigtausendstel (lohnEndjahr erstjahr : Nat) (g : Nat) : Nat :=
  if g = 0 then (if lohnEndjahr = 2026 then 0 else if lohnEndjahr = 2027 then 150 else 250)
  else if g ≤ co2Grenze erstjahr then 600 else 800

/-- Monatlicher Sachbezug. Die Anschaffungskosten sind bei 48 000 Euro gedeckelt, was die Höchstbeträge von 960, 720, 180 und
    300 Euro ergibt. Wer nachweislich im Jahr höchstens 6 000 Kilometer privat fährt, hat den halben Wert (§ 4 Abs 2).
    Ein nicht nachgewiesener Wert bleibt ohne Nachweis (voller Wert).
    @key 20001641/p4/abs1/satz1, 20001641/p4/abs2, 20001641/p8/abs8/z1, 20001641/p8/abs8/z2/satz1, 20001641/p8/abs8/z2/litb, 20001641/p8/abs13 -/
def monat (lohnEndjahr erstjahr akCent : Nat) (emission : Emission) (nachgewiesenPrivatKmJahr : Option Nat) : Sachbezugswert :=
  if akCent = 0 || erstjahr > lohnEndjahr then .eingabeUngueltig
  else if lohnEndjahr < 2026 || erstjahr < 2021 then .ausserhalbModell
  else match emission with
    | .keinWert => .altfassung
    | .gramm g =>
      .wert ⟨min akCent 4800000 * satzAchtzigtausendstel lohnEndjahr erstjahr g *
        (if nachgewiesenPrivatKmJahr.any (· ≤ 6000) then 1 else 2)⟩

/-- Wer nachweislich höchstens 6 000 Kilometer im Jahr privat fährt, hat genau den halben Sachbezug. -/
theorem wenig_privatfahrten_halbiert (l e ak : Nat) (g : Nat) (k : Nat) (hk : k ≤ 6000)
    (b1 b2 : BruchCent) (h1 : monat l e ak (.gramm g) (some k) = .wert b1)
    (h2 : monat l e ak (.gramm g) none = .wert b2) : 2 * b1.achtzigtausendstel = b2.achtzigtausendstel := by
  unfold monat at h1 h2
  by_cases c1 : (decide (ak = 0) || decide (e > l)) = true
  · simp [c1] at h1
  · by_cases c2 : (decide (l < 2026) || decide (e < 2021)) = true
    · simp [c1, c2] at h1
    · simp [c1, c2, hk] at h1 h2
      subst h1
      subst h2
      generalize min ak 4800000 * satzAchtzigtausendstel l e g = x
      show 2 * x = x * 2
      omega

/-- Der monatliche Sachbezug beträgt höchstens 960 Euro (96 000 Cent), den höchsten Wert nach Z 1. -/
theorem sachbezug_hoechstens_960_euro (l e ak g : Nat) (p : Option Nat) (b : BruchCent)
    (h : monat l e ak (.gramm g) p = .wert b) : b.achtzigtausendstel ≤ 96000 * 80000 := by
  unfold monat at h
  split at h
  · cases h
  · split at h
    · cases h
    · cases h
      have hs : satzAchtzigtausendstel l e g ≤ 800 := by
        unfold satzAchtzigtausendstel
        by_cases h0 : g = 0 <;> by_cases h1 : l = 2026 <;> by_cases h2 : l = 2027 <;>
          by_cases h3 : g ≤ co2Grenze e <;> simp [h0, h1, h2, h3]
      have hf : (if p.any (· ≤ 6000) then 1 else 2) ≤ 2 := by split <;> omega
      have h1 : min ak 4800000 * satzAchtzigtausendstel l e g ≤ 4800000 * 800 :=
        Nat.mul_le_mul (Nat.min_le_right _ _) hs
      have h2 := Nat.mul_le_mul h1 hf
      simpa using h2

example : monat 2026 2025 5000000 (.gramm 0) none = .wert ⟨0⟩ ∧
  monat 2027 2025 5000000 (.gramm 0) none = .wert ⟨18000*80000⟩ ∧
  monat 2028 2025 5000000 (.gramm 0) none = .wert ⟨30000*80000⟩ ∧
  monat 2026 2025 5000000 (.gramm 126) (some 6000) = .wert ⟨36000*80000⟩ ∧
  monat 2026 2025 5000000 (.gramm 127) (some 6001) = .wert ⟨96000*80000⟩ ∧
  monat 2026 2025 5000000 .keinWert none = .altfassung ∧
  monat 2025 2025 5000000 (.gramm 0) none = .ausserhalbModell ∧
  monat 2026 2020 5000000 (.gramm 0) none = .ausserhalbModell ∧
  monat 2026 2027 5000000 (.gramm 0) none = .eingabeUngueltig ∧
  monat 2026 2025 0 (.gramm 0) none = .eingabeUngueltig ∧
  monat 2026 2026 5000000 (.gramm 126) none = .wert ⟨72000*80000⟩ ∧
  co2Grenze 2025 = 126 ∧ co2Grenze 2021 = 138 := by decide
end AustrianLawLean.Sachbezug

namespace AustrianLawLean.EStG.AnlagenUndFahrzeuge
open AustrianLawLean AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
/- EStG § 8 Abs. 6 Z 1 Satz 2. Vorbenutzung in vollen Monaten,
   unabhängig vom Zeitpunkt der Erstzulassung nach PKW-AngemessenheitsVO. -/
def gebraucht (vorher rest : Nat) (schule : Bool) (anteil : Nat) : EStG.Sonderdauer.Grenze :=
  if vorher = 0 ∨ rest = 0 then .ungueltig
  else EStG.Sonderdauer.neuPkw (vorher+rest) schule anteil

example : gebraucht 1 59 false 0 = .unterschritten ∧ gebraucht 36 59 false 0 = .unterschritten ∧
  gebraucht 36 60 false 0 = .eingehalten ∧ gebraucht 36 1 false 8000 = .ausgenommen := by decide

/- § 13 EStG. Bilanzierung im Kalenderwirtschaftsjahr, Anschaffung
   und Betriebsbereitschaft im selben Jahr. Kein Zahlungszeitpunkt als Input.
   Wiederverwendung des reinen Grenz- und Einheitstests aus der Anlagenprüfung. -/
def bilanzGWG (teile : List Nat) (einheit : Wertung) (abnutzbar ueberlassung wahl : Bool)
    (anschaffung jahr : Nat) : EStG.AnlagenErgaenzung.Sofort :=
  EStG.AnlagenErgaenzung.sofort .anschaffungsjahr teile einheit abnutzbar ueberlassung wahl anschaffung anschaffung jahr

example : bilanzGWG [100000] .ja true false true 2026 2026 = .betrag 100000 ∧
  bilanzGWG [100001] .ja true false true 2026 2026 = .betrag 0 ∧
  bilanzGWG [100000] .ja true false true 2026 2027 = .betrag 0 ∧
  bilanzGWG [90000] .ja true false true 2022 2022 = .betrag 0 := by decide

/- PKW-AngemessenheitsVO §§ 2–3. Erstzulassung und
   erste Vermietung ab 2005, Jahr der Anschaffung oder erstmaligen Vermietung als Eingabe.
   60-Monats-Grenze datumsscharf vorab prüfen.
   Bruttowerte ohne selbständige Ausstattung. -/
inductive Fahrzeugfall where
  | gebraucht (bis60Monate : Bool) (neupreisNachRabatt kaufpreis : Nat)
  | leasing (basisErstvermietung : Nat)
  | miete (tage basisErstvermietung : Nat)
/-- Bruch der anzuerkennenden Kosten, kein Geldbetrag. -/
inductive Anerkennungsquote where
  | fehler | zeitraumOffen | auslegungOffen | kurzzeit | anteil (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- Die anerkannte Quote bei Anschaffungskosten oder Basis `basis` im `jahr` (Höchstbetrag nach `hoechstCent`). -/
def begrenzt (jahr basis : Nat) : Anerkennungsquote :=
  if jahr < 2004 then .zeitraumOffen
  else if basis = 0 then .fehler
  else .anteil (min (EStG.PkwAngemessenheit.hoechstCent jahr) basis) basis

/-- Modellgrenze — Die Quote für Leasing und Miete bestimmt keinen Aktivposten nach EStG § 8 Abs. 6
    Z 2. Die Mindestdauer für Neufahrzeuge ist eine eigene Prüfung.
    @key 20003797/p2/t1/satz1, 20003797/p2/t1/satz2, 20003797/p2/t1/satz3, 20003797/p3/t1/satz1, 20003797/p3/t1/satz2 -/
def fahrzeug (jahr : Nat) : Fahrzeugfall → Anerkennungsquote
  | .gebraucht jung neu kauf =>
    if kauf = 0 ∨ (jung ∧ neu = 0) then .fehler
    else if jung && kauf > max neu (EStG.PkwAngemessenheit.hoechstCent jahr) then .auslegungOffen
    else begrenzt jahr (if jung then neu else kauf)
  | .leasing basis => begrenzt jahr basis
  | .miete tage basis => if tage = 0 then .fehler else if tage ≤ 21 then .kurzzeit else begrenzt jahr basis

/-- Ausgang der Betragsrechnung beim Gebrauchtkauf. -/
inductive Betragsbruch where
  /-- Kein Betrag; der Grund ist die Quote. -/
  | keiner (grund : Anerkennungsquote)
  /-- Anerkannter Betrag als Zähler und Nenner vor Rundung (Zähler durch Nenner ergibt den Betrag in Cent). -/
  | bruch (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- Exakter Betrag in Cent als Zähler und Nenner vor Rundung.

    Wortlautfrage — PKW-AngemessenheitsVO §§ 1–2. Gilt bei Kauf innerhalb von 60 Monaten zusätzlich
    die absolute Grenze? Bei 39.000 Euro rabattiertem Neupreis und 42.000 Euro Kaufpreis ergibt
    die reine Verhältnisrechnung 42.000 Euro, mit zusätzlicher Deckelung 40.000 Euro. Der Fall bleibt offen. -/
def gebrauchtCent (jahr : Nat) (jung : Bool) (neu kauf : Nat) : Betragsbruch :=
  match fahrzeug jahr (.gebraucht jung neu kauf) with
  | .anteil z n => .bruch (kauf*z) n
  | q => .keiner q

/-- VwGH 98/14/0165, ECLI:AT:VWGH:2004:1998140165.X03.
    Im jungen Gebrauchtfall bleibt bei nachgewiesenem Neupreis über der Grenze
    und positivem Kaufpreis bis zum Neupreis die Quote kleiner als eins.
    Keine Aussage zum offenen Fall eines höheren Kaufpreises. -/
theorem luxustangenteBeiGebrauchtkauf (jahr neu kauf : Nat) (hj : 2005 ≤ jahr)
    (h : 4000000 < neu) (hk : 0 < kauf) (hle : kauf ≤ neu) :
    fahrzeug jahr (.gebraucht true neu kauf) = .anteil 4000000 neu := by
  have hg : EStG.PkwAngemessenheit.hoechstCent jahr = 4000000 := by
    simp [EStG.PkwAngemessenheit.hoechstCent]; omega
  simp [fahrzeug, begrenzt, hg, Nat.ne_of_gt hk, Nat.ne_of_gt (show 0 < neu by omega),
    Nat.max_eq_left (Nat.le_of_lt h), Nat.min_eq_left (Nat.le_of_lt h), Nat.not_lt_of_ge hle,
    show ¬ jahr < 2004 by omega]

example : fahrzeug 2026 (.gebraucht true 0 4200000) = .fehler ∧
  fahrzeug 2026 (.gebraucht true 3900000 4200000) = .auslegungOffen ∧
  gebrauchtCent 2026 true 6000000 3000000 = .bruch (3000000*4000000) 6000000 ∧
  gebrauchtCent 2026 true 3900000 4200000 = .keiner .auslegungOffen ∧
  fahrzeug 2026 (.gebraucht true 6000000 3000000) = .anteil 4000000 6000000 ∧
  fahrzeug 2026 (.gebraucht false 6000000 3000000) = .anteil 3000000 3000000 ∧
  fahrzeug 2003 (.leasing 6000000) = .zeitraumOffen ∧
  fahrzeug 2004 (.leasing 6000000) = .anteil 3400000 6000000 ∧
  fahrzeug 2026 (.miete 1 6000000) = .kurzzeit ∧ fahrzeug 2026 (.miete 0 6000000) = .fehler ∧
  fahrzeug 2026 (.miete 21 6000000) = .kurzzeit ∧
  fahrzeug 2026 (.miete 22 6000000) = .anteil 4000000 6000000 := by decide

/- Dienstreise im Inland, § 26 Z 4 lit. b–c EStG. Bestätigte Inlandsdienstreise nach
   24-Stunden-Methode. Nächte ohne höheren Kostennachweis, keine Mahlzeiten.
   Nur bestätigte tatsächliche Nächte, maximal eine je angebrochenem
   24-Stunden-Block als Plausibilitätsgrenze dieses Modells.
   Jeweils nur der maximal begünstigte Teil des Arbeitgeberersatzes in Cent. -/

/-- Ob das Nächtigungsgeld auch zusteht, wenn der Arbeitgeber die Unterkunft stellt. Der Wortlaut des § 26 Z 4 lit c verlangt nur, dass
    keine höheren Kosten nachgewiesen werden. -/
inductive NaechtigungLesart where
  | auchBeiGestellterUnterkunft
  | nurOhneGestellteUnterkunft
  deriving DecidableEq, Repr

/-- Ausgang der Dienstreiseberechnung. -/
inductive Dienstreise where
  /-- Keine Dauer oder mehr Nächte als angebrochene 24-Stunden-Blöcke. -/
  | eingabeUngueltig
  /-- Höchstens begünstigtes Tagesgeld und Nächtigungsgeld in Cent. -/
  | betraege (tagegeldCent nachtgeldCent : Nat)
  deriving DecidableEq, Repr

open EStG.Arbeitgeberleistungen in
/-- Tagesgeld bis 30 Euro je Tag (Zwölftel je angefangener Stunde nach drei Stunden) und Nächtigungsgeld bis 17 Euro je Nacht.
    @key 10004570/p26/z4/litb/satz1, 10004570/p26/z4/litb/satz2, 10004570/p26/z4/litb/satz3, 10004570/p26/z4/litb/satz4, 10004570/p26/z4/litc -/
def dienstreiseInland (l : NaechtigungLesart) (minuten tagegeld naechte nachtgeld : Nat)
    (unterkunftGestellt : Bool) : Dienstreise :=
  if minuten = 0 ∨ naechte > (minuten+1439)/1440 then .eingabeUngueltig else
    .betraege (min tagegeld (tagesgeldInlandCent minuten))
      (if unterkunftGestellt && l == .nurOhneGestellteUnterkunft then 0
       else min nachtgeld (naechte * naechtigungInlandGrenzeCent 0))

open EStG.Arbeitgeberleistungen in
/-- Das begünstigte Nächtigungsgeld beträgt höchstens 17 Euro je Nacht. -/
theorem nachtgeld_hoechstens_17_euro (l : NaechtigungLesart) (m t n g : Nat) (u : Bool) (a b : Nat)
    (h : dienstreiseInland l m t n g u = .betraege a b) : b ≤ n * 1700 := by
  unfold dienstreiseInland at h
  split at h
  · cases h
  · cases h
    split
    · omega
    · exact Nat.le_trans (Nat.min_le_right _ _) (by simp [naechtigungInlandGrenzeCent])

/-- Nach dem Wortlaut (ohne die Annahme) ändert eine gestellte Unterkunft nichts. -/
theorem gestellte_unterkunft_nach_lesart (m t n g : Nat) :
    dienstreiseInland .auchBeiGestellterUnterkunft m t n g true =
      dienstreiseInland .auchBeiGestellterUnterkunft m t n g false := by
  simp [dienstreiseInland]

example : dienstreiseInland .nurOhneGestellteUnterkunft 180 3000 0 1700 false = .betraege 0 0 ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 181 3000 0 0 false = .betraege 1000 0 ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 1440 4000 1 2000 false = .betraege 3000 1700 ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 1440 4000 1 2000 true = .betraege 3000 0 ∧
  dienstreiseInland .auchBeiGestellterUnterkunft 1440 4000 1 2000 true = .betraege 3000 1700 ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 0 0 1 1700 false = .eingabeUngueltig ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 180 3000 5 8500 false = .eingabeUngueltig ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 1 3000 0 0 false = .betraege 0 0 ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 1 3000 1 4000 false = .betraege 0 1700 ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 1441 4000 2 4000 false = .betraege 3250 3400 ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 1441 4000 3 4000 false = .eingabeUngueltig ∧
  dienstreiseInland .nurOhneGestellteUnterkunft 1440 4000 2 4000 false = .eingabeUngueltig := by decide
end AustrianLawLean.EStG.AnlagenUndFahrzeuge
