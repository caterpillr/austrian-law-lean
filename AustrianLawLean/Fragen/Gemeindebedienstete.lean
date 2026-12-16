import AustrianLawLean.GVBG.Kuendigungsfrist
import AustrianLawLean.GVBG.Befristung
import AustrianLawLean.StmkGVBG.Kuendigung
import AustrianLawLean.SbgGVBG.Kuendigung
import AustrianLawLean.TGVBG.Kuendigung

/-!
# Fragen: Gemeinde-Vertragsbedienstete (Tirol, Salzburg, Steiermark)

Beispielfragen an die Module zu den Gemeinde-Vertragsbedienstetengesetzen von Tirol (`TGVBG`), Salzburg (`SbgGVBG`) und
Steiermark (`StmkGVBG`) sowie den gemeinsamen Modulen `GVBG.Kuendigungsfrist` und `GVBG.Befristung`. Die Antworten gelten im
Modell (siehe Dateikopf der Module); Monate sind volle Monate, Lesarten stehen dort. Die Fragen sind Fragen nach dem Gesetz,
keine Entscheidung eines Einzelfalls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindebedienstete

open AustrianLawLean.GVBG.Kuendigungsfrist (Frist kuendigungsfrist)

/-! ## Kündigung ohne Grund in der Probe- und Anfangszeit -/

open AustrianLawLean.TGVBG.Kuendigung in
/-- **Frage:** Eine Gemeinde in Tirol will das Dienstverhältnis einer Vertragsbediensteten nach elf Monaten mündlich und ohne Angabe
    eines Grundes kündigen. Darf sie das? **Antwort:** Ja. Vor Ablauf eines ununterbrochenen Jahres genügt eine Kündigung ohne
    Grund, auch mündlich (§ 94 Abs 1 Satz 2 TGVBG). Mit dem zwölften Monat ändert sich das: dann braucht es Schriftform und einen
    Grund (`kuendigung_grenze_zwoelf_monate`). Die Monatszählung ist eine Lesart. -/
theorem frage_tirol_elf_monate :
    kuendigungsform 11 = .formfreiOhneGrund := by
  decide

open AustrianLawLean.StmkGVBG.Kuendigung in
/-- **Frage:** Dieselbe Kündigung soll in Steiermark nach dreizehn Monaten erfolgen, mündlich und ohne Grund. Ist das zulässig?
    **Antwort:** Nein. Der Dienstgeber kann nach einem Jahr nur schriftlich und mit Angabe des Grundes kündigen (§ 35 Abs 1 GVBG
    1962; bei weniger als der halben Wochenarbeitszeit erst nach zwei Jahren, `kuendigung_grund_ab_zwoelf_monaten`). Für eine
    Vollzeitkraft ist die Kündigung also ohne Grund nicht möglich. -/
theorem frage_stmk_dreizehn_monate :
    kuendigungNurMitGrund 13 false = true := by
  decide

open AustrianLawLean.SbgGVBG.Kuendigung in
/-- **Frage:** Eine Gemeinde in Salzburg kündigt ein unbefristetes Dienstverhältnis nach achtzehn Monaten ohne Angabe von Gründen,
    mit der gesetzlichen Frist. Ist das zulässig? **Antwort:** Ja. Die Pflicht, die Gründe anzugeben, beginnt in Salzburg erst nach
    zwei ununterbrochenen Dienstjahren (§ 116 Abs 1 Satz 2 GVBG 2001, `begruendung_ab_zwei_jahren`). Im selben Zeitraum verlangt
    Steiermark einen Grund; der Unterschied ist im Modell damit festgestellt, aber nicht bewertet. -/
theorem frage_salzburg_achtzehn_monate :
    begruendungNoetig 18 = false ∧ AustrianLawLean.StmkGVBG.Kuendigung.kuendigungNurMitGrund 18 false = true := by
  decide

/-! ## Kündigungsfrist -/

/-- **Frage:** Nach fünf Jahren und zwei Monaten Dienstzeit will eine Vertragsbedienstete in Salzburg kündigen. Beträgt die
    Kündigungsfrist drei Monate? **Antwort:** Ja, drei Monate (§ 117 GVBG 2001, Stufe „5 Jahre 3 Monate“). Die Frist endet dann
    mit dem Ablauf eines Kalendermonats; wann genau das ist, rechnet das Modell nicht (siehe Abschnitt „Nicht modelliert“ im Kopf von `GVBG.Kuendigungsfrist`). Dieselbe Tabelle
    steht in Tirol (§ 95) und Steiermark (§ 36). -/
theorem frage_frist_fuenf_jahre_zwei_monate :
    kuendigungsfrist 62 = .monate 3 := by
  decide

/-- **Frage:** Eine Vertragsbedienstete hat genau sechs Monate in einer Gemeinde in Steiermark gearbeitet. Ist die Kündigungsfrist
    schon ein Monat? **Antwort:** Nein. Ab sechs Monaten beträgt die Frist zwei Wochen; ein Monat gilt erst ab einem Jahr
    (§ 36 Abs 1 GVBG 1962). -/
theorem frage_frist_sechs_monate :
    kuendigungsfrist 6 = .wochen 2 ∧ kuendigungsfrist 6 ≠ .monate 1 := by
  decide

/-! ## Probezeit und Befristung -/

open AustrianLawLean.TGVBG.Kuendigung in
/-- **Frage:** Eine Gemeinde in Tirol möchte eine dreimonatige Probezeit vereinbaren. Ist das zulässig? **Antwort:** Nein. Nach der Lesart
    des Modells kann eine Probezeit in Tirol nur für den ersten Monat vereinbart werden (§ 6 Abs 6 GVBG 2012,
    `probezeit_hoechstens_ein_monat`; die Lesart steht im Kopf des Moduls).
    Die Probezeit in Steiermark (§ 8 Abs 4) und Salzburg (§ 10a) darf drei Monate dauern (`probe_hoechstens_drei_monate`). -/
theorem frage_tirol_probezeit_drei_monate :
    probezeitZulaessig 3 = false ∧ AustrianLawLean.GVBG.Befristung.probeZulaessig 3 = true := by
  decide

open AustrianLawLean.TGVBG.Kuendigung in
/-- **Frage:** Ein befristeter Vertrag in Tirol soll zweimal um je drei Monate verlängert werden. Geht das? **Antwort:** Nein.
    Eine befristete Anstellung kann in Tirol nur einmal verlängert werden, und die Verlängerung darf drei Monate nicht überschreiten
    (§ 6 Abs 4 GVBG 2012); die Ausnahmen des Abs 5 (Vertretung, Ausbildung) liegen hier nicht vor (`befristung_einmal_drei_monate`). -/
theorem frage_tirol_zweimal_verlaengern :
    befristungZulaessig false 2 6 = false := by
  decide

open AustrianLawLean.GVBG.Befristung in
/-- **Frage:** Ein befristeter Vertrag in Steiermark soll zweimal verlängert werden, die beiden Verlängerungen zusammen dauern zwei
    Jahre. Ist das zulässig? **Antwort:** Ja. Zweimal verlängern ist zulässig, die Verlängerungen dürfen insgesamt zwei Jahre nicht
    überschreiten (§ 8 Abs 4 GVBG 1962; Salzburg § 11 Abs 1 gleich, `verlaengerung_zwei_jahre`). Die Summe ist eine Lesart. -/
theorem frage_stmk_zwei_verlaengerungen :
    verlaengerungZulaessig 2 24 = true := by
  decide

end AustrianLawLean.Fragen.Gemeindebedienstete
