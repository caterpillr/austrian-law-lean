import AustrianLawLean.TirolKrankenfuersorge.Landeslehrer
import AustrianLawLean.TirolKrankenfuersorge.Landesbeamte
import AustrianLawLean.TirolKrankenfuersorge.Innsbruck

/-!
# Fragen: Krankenfürsorge der Bediensteten in Tirol

Beispielfragen an `TirolKrankenfuersorge/Landeslehrer.lean` (Landeslehrer-Krankenfürsorgeordnung, 20001062),
`TirolKrankenfuersorge/Landesbeamte.lean` (Landesbeamten-Krankenfürsorgeordnung, 20001063) und
`TirolKrankenfuersorge/Innsbruck.lean` (Gesetz über die Beendigung, 20000309). Wo die Antwort von einer
Eingabe abhängt, die das Modell nicht kennt, steht sie in der Antwort. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirolKrankenfuersorge

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.TirolKrankenfuersorge

/-- **Frage:** Sie sind Landeslehrer in Tirol. Eine ärztliche Behandlung in der Ordination in Tirol (keine Zahnhilfe, kein Dienstunfall, keine Leistung, für die 100 v.H. gelten) kostet 100 Euro, der Tarif ist 200 Euro. Ersetzt die Krankenfürsorge 95 Euro?
    **Antwort:** Ja. Für ärztliche Hilfe gelten 95 v.H. der nachgewiesenen Kosten, höchstens 95 v.H. des Tarifes (§ 3 Abs 7 Landeslehrer-Krankenfürsorgeordnung). -/
theorem tirol_kf_frage_lehrer_arzt_95 :
    Landeslehrer.aerztlicheHilfe 10000 20000 false false = .betrag 9500 := by
  decide

/-- **Frage:** Sie sind Landeslehrer in Tirol und fahren 25 Kilometer in eine Fahrtrichtung zur nächstgelegenen geeigneten Behandlungsstelle, die Fahrt ist notwendig. Werden die Fahrtkosten ersetzt?
    **Antwort:** Ja. Die Entfernung ist mehr als 20 Kilometer in eine Fahrtrichtung (§ 12 Abs 2 Landeslehrer-Krankenfürsorgeordnung). -/
theorem tirol_kf_frage_lehrer_fahrt_25km :
    Landeslehrer.fahrtkostenErsatz 25000 ja = ja := by
  decide

/-- **Frage:** Sie sind Landeslehrer in Tirol. Ihr Kuraufenthalt dauerte drei Wochen, und ein halbes Jahr davor hatten Sie schon einen Kuraufenthalt. Bekommen Sie einen zweiten ersetzt?
    **Antwort:** Nein. Kuraufenthalte werden innerhalb eines Jahres nur einmal gewährt (§ 14 Abs 5). Das Modell zählt die zwölf Monate vor dem Antritt (Lesart). Die Kosten ärztlich verordneter Kuranwendungen können bei medizinischer Notwendigkeit trotzdem ersetzt werden (Satz 2). -/
theorem tirol_kf_frage_lehrer_kur_zweiter :
    Landeslehrer.kur 21 offen ja ja 1 1 = nein := by
  decide

/-- **Frage:** Sie sind Landesbeamtin in Tirol und haben seit dem 14. Juli 2026 zwölf Rezeptgebühren bezahlt. Bekommen Sie dafür insgesamt 48 Euro zurück?
    **Antwort:** Ja. Die Verwaltungskommission erstattet 4 Euro je bezahlter Rezeptgebühr zurück (§ 3 Abs 3 Landesbeamten-Krankenfürsorgeordnung; zwölf mal 4 Euro). -/
theorem tirol_kf_frage_beamte_rezept_48 :
    Landesbeamte.rueckerstattung 12 = 4800 := by
  decide

/-- **Frage:** Sie sind Landesbeamter in Tirol. Eine Zahnbehandlung in der Ordination kostet 100 Euro, der Tarif ist 200 Euro. Ersetzt die Krankenfürsorge die ganzen 100 Euro?
    **Antwort:** Ja. Zahnhilfe gehört bei den Landesbeamten zur ärztlichen Hilfe mit 100 v.H. (§ 3 Abs 7 Landesbeamten-Krankenfürsorgeordnung). -/
theorem tirol_kf_frage_beamte_zahn_100 :
    Landesbeamte.aerztlicheHilfe 10000 20000 false = .betrag 10000 := by
  decide

/-- **Frage:** Sie waren Beamter der Stadt Innsbruck (Tirol), Ihr anspruchsbegründender Unfall war am 30. September 2004. Gilt für Sie noch das Gemeindebeamten-Kranken- und Unfallfürsorgegesetz 1998?
    **Antwort:** Ja. Das Ereignis liegt vor dem Inkrafttreten am 1. Oktober 2004 (§ 1 Abs 1 des Innsbrucker Gesetzes). -/
theorem tirol_kf_frage_innsbruck_vorher :
    Innsbruck.gkufgAnwendbar ⟨2004, 9, 30⟩ = ja := by
  decide

/-- **Frage:** Sie waren Beamter der Stadt Innsbruck (Tirol), Ihr Unfall war am 1. Oktober 2004. Gilt noch das alte Gesetz von 1998?
    **Antwort:** Nein. Das Ereignis ist nicht vor dem Inkrafttreten eingetreten (§ 1 Abs 1 und § 7 Abs 1 des Innsbrucker Gesetzes). -/
theorem tirol_kf_frage_innsbruck_am_tag :
    Innsbruck.gkufgAnwendbar ⟨2004, 10, 1⟩ = nein := by
  decide

end AustrianLawLean.Fragen.TirolKrankenfuersorge
