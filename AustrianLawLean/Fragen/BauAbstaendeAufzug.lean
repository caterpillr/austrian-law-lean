import AustrianLawLean.OoeBauTG.Abstaende
import AustrianLawLean.OoeBauTG.Aufzug
import AustrianLawLean.SbgBebauungsG.Abstaende

/-!
# Fragen: Abstände und Personenaufzug in Oberösterreich und Salzburg

Beispielfragen an die Module zum Oberösterreichischen Bautechnikgesetz 2013 (§ 25 Abs 3, § 40, § 41) und zum Salzburger
Bebauungsgrundlagengesetz (§ 25 Abs 3, Abs 7a). Die Antworten gelten im Modell (siehe Dateikopf der Module) für die dort genannte
Fassung und setzen die genannten Tatsachen voraus. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BauAbstaendeAufzug

/-! ## Oberösterreich -/

open AustrianLawLean.OoeBauTG.Aufzug in
/-- **Frage:** Sie möchten in Oberösterreich ein Wohnhaus mit vier Geschoßen über dem Erdboden neu bauen. Muss es einen
    Personenaufzug haben?
    **Antwort:** Ja. Nach § 25 Abs 3 Satz 1 des Oö. Bautechnikgesetzes 2013 ist bei einem Neubau eines Wohngebäudes mit mehr als
    drei Geschoßen über dem Erdboden mindestens ein Personenaufzug zu errichten. Die Baubehörde kann im Einzelfall Erleichterungen
    zulassen (§ 53); klären Sie das vor der Einreichung. -/
theorem frage_ooe_aufzug_vier_geschosse :
    aufzugsPflicht ⟨2026, 6, 1⟩ true .neubau 4 = .ja := by decide

open AustrianLawLean.OoeBauTG.Abstaende in
/-- **Frage:** Ihr neues Haus in Oberösterreich wird 10 m hoch. Reichen 3,34 m Abstand zur Nachbargrenze?
    **Antwort:** Ja, bei einer Höhe von über 9 m muss der Abstand ein Drittel der Höhe betragen (§ 40 Z 1 Satz 2), 3,34 m reichen.
    Mit 3,33 m wird er unterschritten, außer es greift eine Ausnahme nach § 41 Abs 1. Das gilt für einen Neubau, wenn kein Bebauungsplan
    etwas anderes festlegt, das Fluchtniveau nicht über 22 m und die Traufenhöhe nicht allseits über 25 m liegt (§ 40 Z 3), kein
    Schutzdach betroffen ist und die Baubehörde aus Brandschutzgründen keinen größeren Abstand vorschreibt (§ 40 Z 4). -/
theorem frage_ooe_abstand_zehn_meter :
    ergebnis { muster with hoeheCm := 1000, abstandCm := 334 } = .eingehalten := by decide

/-! ## Salzburg -/

open AustrianLawLean.SbgBebauungsG.Abstaende in
/-- **Frage:** Reichen in Salzburg 6 m Abstand zur Grundgrenze für ein 8 m hohes Haus?
    **Antwort:** Ja, 6 m reichen, wenn kein Bebauungsplan und keine andere Vorschrift einen größeren Abstand verlangt und die Front nicht
    gegen eine Verkehrsfläche liegt. Der Abstand muss drei Viertel der Höhe bis zum obersten Gesimse oder zur obersten Dachtraufe, vom
    gewachsenen Gelände gemessen, betragen, jedenfalls aber 4 m (§ 25 Abs 3 Satz 1 des Salzburger Bebauungsgrundlagengesetzes). Mit 5,99 m ist der
    Abstand nicht eingehalten. Eine unbebaubare Fläche an der Grenze kann den Abstand verringern, aber nicht unter 4 m. -/
theorem frage_sbg_abstand_acht_meter :
    grenzabstand { muster with abstandCm := 600 } = .eingehalten := by decide

open AustrianLawLean.SbgBebauungsG.Abstaende in
/-- **Frage:** Darf in Salzburg eine Garage mit 9 m Länge in 2 m Abstand zur Nachbargrenze stehen, auch wenn der Abstand sonst nicht reicht?
    **Antwort:** Ja, wenn die Seitenlänge an dieser Nachbarseite 10 m nicht überschreitet (§ 25 Abs 7a Z 3 bei Garagen), der Abstand
    mindestens 2 m beträgt (Z 2; ohne Zustimmung der Nachbarn nicht weniger), und die Höhen und die anderen Bedingungen des Absatzes 7a
    eingehalten sind. Unter 2 m gilt das nur mit der formgerechten Zustimmung der Nachbarn; ohne sie lautet die Antwort Nein. Die Länge wird für jede Nachbarseite gesondert beurteilt
    (VwGH Ro 2023/06/0014). Dieser Absatz gilt nur für Nebenanlagen zu Wohnbauten. -/
theorem frage_sbg_garage_neun_meter :
    nebenanlageDarf { musterNebenanlage with garageOderUeberdacht := true, seitenlaengeCm := 900, abstandZurGrenzeCm := 200 } = .ja := by decide

end AustrianLawLean.Fragen.BauAbstaendeAufzug
