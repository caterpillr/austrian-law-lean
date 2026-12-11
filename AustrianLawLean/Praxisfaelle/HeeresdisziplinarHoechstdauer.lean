import AustrianLawLean.PersFrBVG.Festnahme

/-!
# Praxisfall 19: Vorläufige Festnahme eines Soldaten bis zu 48 Stunden: Verstoß gegen die 24-Stunden-Grenze des Art 4 Abs 5 PersFrBVG

Der VfGH hebt auf Antrag eines Unabhängigen Verwaltungssenats die Sätze des § 41 Abs 5 Heeresdisziplinargesetz 1985 auf, die eine Anhaltung des vorläufig festgenommenen Soldaten bis zu 48 Stunden zulassen: Eine Festnahme wegen des Verdachts einer Verwaltungsübertretung (nach dem Heeresdisziplinargesetz) darf nach Art 4 Abs 5
iVm Art 2 Abs 1 Z 3 PersFrBVG „keinesfalls länger als 24 Stunden“ dauern. Das Modell kommt auf dieselbe Grenze: Die Frist des Art 4 Abs 5 (24 Stunden) ist strenger als eine Frist von 48 Stunden, und es gibt Anhaltungen, die die 48-Stunden-Regel zulässt und Art 4 Abs 5 nicht (`hdg_regel_zu_weit`).

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH G155/91, 5. 10. 1991 (Erkenntnis, Normenkontrolle nach Art 140 Abs 1 B-VG)
* **ECLI:** ECLI:AT:VFGH:1991:G155.1991
* **RIS-Dokumentnummer:** JFT_10088995_91G00155_00 (Sammlungsnummer 12845)
* **Angewandter Rechtssatz:** Leitsatz der Entscheidung (JFT_10088995_91G00155_00); ein Rechtssatz (JFR_10088995_91G00155_01) gibt dieselbe Lösung wieder („keinesfalls länger als 24 Stunden angehalten werden“, Art 4 Abs 5 PersFrSchG 1988). Der Leitsatz lautet: „Aufhebung der Bestimmung im HeeresdisziplinarG über die höchstzulässige Haftdauer von 48 Stunden bei einer vorläufigen Festnahme wegen Widerspruchs zur neuen Höchstgrenze von 24 Stunden im neu inkraftgetretenen BVG über den Schutz der persönlichen Freiheit“.
* **Tragende Stelle (RIS-Volltext, Begründung III. 2.):** „Ebensowenig bedarf es einer weiteren Erörterung, daß die beiden angefochtenen Gesetzesstellen wegen der in ihnen festgelegten Höchstdauer der Anhaltung des vorläufig festgenommenen Soldaten von 48 Stunden mit der eben dargestellten Verfassungsrechtslage unvereinbar sind, gemäß der die Höchstdauer der Anhaltung 24 Stunden beträgt.“

## Sachverhalt

Anlass der Antragstellung war ein Beschwerdeverfahren vor dem Unabhängigen Verwaltungssenat Burgenland: Ein zum Grundwehrdienst verpflichteter Beschwerdeführer wandte sich gegen insgesamt elf vorläufige Festnahmen (einmal wegen unerlaubter Abwesenheit durch eine Militärstreife, sonst wegen Nichtbefolgung von Befehlen durch einen Offizier) „mit jeweils darauffolgender, 24 Stunden nicht überschreitender Anhaltung“.
§ 41 Abs 5 HDG sah vor: „Der Festgenommene ist binnen 48 Stunden nach der Festnahme entweder freizulassen oder der zur weiteren Verfolgung berufenen Behörde zu überstellen. Die vorläufige Festnahme ist jedenfalls mit Ablauf von 48 Stunden nach der Festnahme aufzuheben.“ Der Senat hatte das Bedenken, die Dauer von 48 Stunden sei mit Art 4 Abs 5 iVm Art 2 Abs 1 Z 3 PersFrBVG unvereinbar, das für eine Festnahme zum Zweck der Vorführung
wegen des Verdachts einer Verwaltungsübertretung höchstens 24 Stunden zulasse. Die Bundesregierung sah von einer inhaltlichen Äußerung ab und wies auf die vorbereitete Änderung hin, die die Dauer auf höchstens 24 Stunden begrenzen soll.

## Wertungen des Gerichts

* Pflichtverletzungen von Soldaten, die nach dem HDG zu ahnden sind, sind „im Sinne des Art2 Abs1 Z3 des bezogenen BVG als Verwaltungsübertretungen zu beurteilen“; es genüge, „auf die im Dritten Hauptstück des B-VG vorgenommene systematische Zuordnung des Bundesheeres zur Verwaltung hinzuweisen“. Das Modell nimmt den Grund Z 3 als gegeben (`Freiheitsgrund.vorfuehrungWegenVerwaltungsuebertretung`).
* Der Widerspruch wurde „durch das Inkrafttreten des BVG über den Schutz der persönlichen Freiheit mit 1. Jänner 1991 (Art8 Abs1 leg.cit.) herbeigeführt“.

## Ergebnis

Spruch: Der vorletzte und der letzte Satz des § 41 Abs 5 HDG werden als verfassungswidrig aufgehoben; die Aufhebung tritt mit Ablauf des 31. März 1992 in Kraft (Art 140 Abs 5 B-VG), frühere Bestimmungen treten nicht wieder in Kraft. Modell: Die Regel des HDG (`hdgRegel`, 48 Stunden) lässt eine Anhaltung von 30 Stunden zu, Art 4 Abs 5 (24 Stunden) nicht (`hdg_regel_zu_weit`); in
den elf Anlassfällen (Anhaltung bis 24 Stunden) halten beide Regeln (`anlassfaelle_halten_beide`); eine Frist von 24 Stunden, wie sie die Bundesregierung ankündigte, ist die des Art 4 Abs 5 (`neue_regel_wie_abs5`).

## Verwendete Module

* `AustrianLawLean.PersFrBVG.Festnahme`: `Stundenfrist`, `anhaltungVerwaltungsuebertretung`, `abs5_strenger_als_abs2`

## Nicht nachgerechnet

* Die Prüfung der Zuständigkeit des Unabhängigen Verwaltungssenats, die Zulässigkeit des Antrags (Art 140 Abs 1 B-VG), die Frist für das Außerkrafttreten (31. 3. 1992, Art 140 Abs 5 B-VG) und die Bindung an das PersFrBVG vor seinem Inkrafttreten.
* Ob die elf Festnahmen im Anlassverfahren rechtmäßig waren (die Anhaltungen blieben unter 24 Stunden) und welche Gründe die Festnahmen trugen (`PersFrBVG.Katalog`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.HeeresdisziplinarHoechstdauer

open AustrianLawLean.PersFrBVG.Festnahme

/-- Die Regel des § 41 Abs 5 HDG 1985: Die Anhaltung endet spätestens mit Ablauf von 48 Stunden nach der Festnahme (Lesart: Genau 48 Stunden nach der Festnahme ist noch zulässig). -/
def hdgRegel : Stundenfrist := ⟨48, true⟩

/-- **Frage:** Darf ein Gesetz bei einer Festnahme wegen des Verdachts einer Verwaltungsübertretung eine Anhaltung bis zu 48 Stunden zulassen? **Antwort:** Nein: Art 4 Abs 5 iVm Art 2 Abs 1 Z 3 PersFrBVG lässt „keinesfalls“ mehr als 24 Stunden zu. Eine Regel von 48 Stunden lässt Anhaltungen zu (etwa 30 Stunden), die Art 4 Abs 5 verbietet; der VfGH hat sie deshalb aufgehoben (G155/91). -/
theorem hdg_regel_zu_weit (b : Nat) :
    hdgRegel.haeltMin b (b + 30 * 60) = true ∧ anhaltungVerwaltungsuebertretung.haeltMin b (b + 30 * 60) = false := by
  simp [hdgRegel, anhaltungVerwaltungsuebertretung, Stundenfrist.haeltMin]

/-- **Frage:** Waren die elf Anhaltungen im Anlassverfahren, die jeweils 24 Stunden nicht überschritten, nach der Höchstdauer in Ordnung? **Antwort:** Ja, nach der Höchstdauer: Eine Anhaltung bis zu 24 Stunden hält sowohl die 48 Stunden des HDG als auch die 24 Stunden des Art 4 Abs 5. Ob die Festnahmen sonst rechtmäßig waren (Grund, Verhältnismäßigkeit), ist damit nicht gesagt. -/
theorem anlassfaelle_halten_beide (b e : Nat) (h : e ≤ b + 24 * 60) :
    hdgRegel.haeltMin b e = true ∧ anhaltungVerwaltungsuebertretung.haeltMin b e = true := by
  refine ⟨?_, ?_⟩ <;> simp only [hdgRegel, anhaltungVerwaltungsuebertretung, Stundenfrist.haeltMin, ite_true] <;>
    exact decide_eq_true (by omega)

/-- **Frage:** Ist die Grenze des Art 4 Abs 5 strenger als die des HDG, und entspricht die von der Bundesregierung angekündigte Neuregelung (höchstens 24 Stunden) der Verfassung? **Antwort:** Ja: Was die 24 Stunden hält, hält auch die 48; und eine Frist von 24 Stunden ist genau die des Art 4 Abs 5. -/
theorem neue_regel_wie_abs5 :
    (∀ b e, anhaltungVerwaltungsuebertretung.haeltMin b e = true → hdgRegel.haeltMin b e = true) ∧
    (⟨24, true⟩ : Stundenfrist) = anhaltungVerwaltungsuebertretung := by
  refine ⟨fun b e h => ?_, rfl⟩
  simp only [hdgRegel, anhaltungVerwaltungsuebertretung, Stundenfrist.haeltMin, ite_true] at h ⊢
  have h' := of_decide_eq_true h
  exact decide_eq_true (by omega)

end AustrianLawLean.Praxisfaelle.HeeresdisziplinarHoechstdauer
