import AustrianLawLean.GVBG.Kuendigungsfrist
import AustrianLawLean.GVBG.Befristung

/-!
# Salzburger Gemeinde-Vertragsbedienstetengesetz 2001: Begründung der Kündigung und befristete Verhältnisse (§ 116 Abs 1)

Fassung: RIS (Landesrecht Salzburg, Gesetzesnummer 20000153, Gemeinde-Vertragsbedienstetengesetz 2001), geltende
Fassung am 16. Dezember 2026. Quelle: § 116 (`LSB40031481`). Die Kündigungsfrist steht in § 117 (`LSB40026972`, Modul
`GVBG.Kuendigungsfrist`), Probe und Befristung in §§ 10a und 11 Abs 1 (Modul `GVBG.Befristung`). Alle Zitate stammen aus dem
Abruf vom 16. 12. 2026, CC BY 4.0.

Zitate:
* **§ 116 Abs 1 Satz 1 und 2:** „Das Dienstverhältnis kann unter Einhaltung der im § 117 geregelten Fristen schriftlich
  gekündigt werden. Wenn das Dienstverhältnis ununterbrochen zwei Jahre gedauert hat, müssen bei einer Kündigung durch die
  Gemeinde die Gründe dafür angegeben werden.“
* **§ 116 Abs 1 Satz 4:** „Von Seiten der Gemeinde können befristete Dienstverhältnisse nach Ablauf eines Jahres binnen
  eines weiteren Jahres ohne Angabe von Gründen und danach unter der Angabe von Gründen durch Kündigung aufgelöst werden.“

## Lesarten

* **„Angabe der Gründe“ ist nicht dasselbe wie „Grund“.** Der Satz verlangt, dass die Gründe bei einer Kündigung nach zwei
  Jahren angegeben werden. Das Modell liest daraus eine Begründungspflicht. Ob der Grund auch tatsächlich bestehen muss, sagt
  § 116 Abs 2 mit der Formulierung „Ein Grund, der den Dienstgeber … zur Kündigung berechtigt“ (Lesart: Der Grund muss bestehen).
  Die Lesart ändert nur, was der Grund leisten muss; die Schwelle (zwei Jahre gegen ein Jahr in Steiermark) ist davon unabhängig.
* **Befristete Verhältnisse:** Die Zeiträume „nach Ablauf eines Jahres“ und „binnen eines weiteren Jahres“ werden ab dem Beginn
  des befristeten Verhältnisses gerechnet (in vollen Monaten, siehe `GVBG.Kuendigungsfrist`).
* **Vollzeit und Teilzeit:** Anders als Steiermark (§ 35 Abs 1) unterscheidet Salzburg hier nicht nach dem Beschäftigungsausmaß.

## Rechtsprechung

Abfrage im RIS am 16. 12. 2026 zu den Gemeinde-Vertragsbedienstetengesetzen: Justiz ((Stichwort Kündigung), „Gemeinde-Vertragsbedienste“), Vwgh und Lvwg („Vertragsbedienstetengesetz“): keine Treffer. Das Modell setzt nur den Wortlaut um.

## Befunde

* **`begruendung_ab_zwei_jahren`:** Bei unbefristeten Verhältnissen setzt die Begründungspflicht erst mit zwei Jahren
  Dienstzeit ein; davor braucht eine Kündigung keine Gründe. Für befristete Verhältnisse gilt das nicht (siehe unten).
* **`befristet_ohne_grund_im_zweiten_jahr`:** Bei einem befristeten Verhältnis darf die Gemeinde im zweiten Jahr ohne Angabe
  von Gründen kündigen; danach nur mit Angabe der Gründe.
* **`begruendung_fehlt_unter_zwei_jahren`:** Bei unbefristeten Verhältnissen ist im Bereich von einem bis zwei Jahren Dienstzeit
  eine Kündigung durch die Gemeinde ohne Angabe von Gründen möglich. Das ist der Abstand zu Steiermark, wo für Vollzeit ab einem
  Jahr ein Grund verlangt wird (bei Teilzeit ab zwei Jahren).

## Nicht modelliert

* § 116 Abs 2 (Kündigungsgründe, Wertungen: gröbliche Verletzung, Ausbildungsverpflichtungen, Änderung der Organisation,
  Regelpensionsalter, Stellenplan) und § 116 Abs 5 (Anfechtungsfrist bei Gemeinde-Personalvertretung).
* § 116 Abs 6 (Kündigung „jedenfalls rechtzeitig“ innerhalb von sechs Wochen ab Bekanntwerden der Gründe): nur eine
  hinreichende Bedingung, daher nicht als Rechenregel modelliert.
* § 116 Abs 3 (Kündigungsbeschränkungen bei Frauen): verweist auf die gesetzlichen Vorschriften.
* § 118 (Sonderurlaub für Arbeitssuche) und § 119 (vorzeitige Auflösung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SbgGVBG.Kuendigung

/-- § 116 Abs 1 Satz 2: Bei einer Kündigung durch die Gemeinde nach zwei ununterbrochenen Dienstjahren müssen die
Gründe angegeben werden. Monate in vollen Zahlen (Lesart, siehe Kopf). -/
def begruendungNoetig (monate : Nat) : Bool :=
  decide (24 ≤ monate)

/-- § 116 Abs 1 Satz 4: Befristetes Verhältnis, Kündigung durch die Gemeinde ohne Angabe von Gründen im zweiten
Jahr nach Beginn (nach Ablauf eines Jahres binnen eines weiteren Jahres). -/
def befristetOhneBegruendung (monate : Nat) : Bool :=
  decide (12 ≤ monate ∧ monate < 24)

/-- Die Begründungspflicht beginnt mit dem 24. Monat: 23 Monate ohne, 24 Monate mit Angabe der Gründe. -/
theorem begruendung_ab_zwei_jahren :
    begruendungNoetig 23 = false ∧ begruendungNoetig 24 = true := by
  decide

/-- Befristetes Verhältnis: im Monat 11 noch nicht, ab Monat 12 ohne Gründe, im 23. Monat noch ohne, ab 24 nicht mehr. -/
theorem befristet_ohne_grund_im_zweiten_jahr :
    befristetOhneBegruendung 11 = false ∧ befristetOhneBegruendung 12 = true ∧
    befristetOhneBegruendung 23 = true ∧ befristetOhneBegruendung 24 = false := by
  decide

/-- Bei unbefristeten Verhältnissen braucht die Gemeinde in Salzburg unter zwei Jahren keine Gründe anzugeben (§ 116 Abs 1 Satz 2). -/
theorem begruendung_fehlt_unter_zwei_jahren :
    ∀ m, m < 24 → begruendungNoetig m = false := by
  decide

/-- Beispiel: Ein befristetes Verhältnis, das 18 Monate gedauert hat, darf die Gemeinde ohne Angabe von Gründen kündigen;
die Kündigungsfrist beträgt dann einen Monat (§ 117, Stufe „1 Jahr 1 Monat“ ab zwölf Monaten). -/
example : befristetOhneBegruendung 18 = true ∧
    AustrianLawLean.GVBG.Kuendigungsfrist.kuendigungsfrist 18 = .monate 1 := by
  decide

end AustrianLawLean.SbgGVBG.Kuendigung
