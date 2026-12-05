import AustrianLawLean.WG.Wehrpflicht
import AustrianLawLean.WG.Stellung
import AustrianLawLean.WG.Aufschub
import AustrianLawLean.ZDG.Zivildiensterklaerung
import AustrianLawLean.ZDG.Dauer
import AustrianLawLean.APSG.Kuendigungsschutz
import AustrianLawLean.APSG.Fristen

/-!
# Fragen: Wehrpflicht und Zivildienst

Beispielfragen an die Module von AP 69 (Wehrgesetz 2001, Zivildienstgesetz, Arbeitsplatz-Sicherungsgesetz).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wehrpflicht

/-! ## Wehrpflicht und Stellung -/

open WG.Wehrpflicht in
/-- **Frage:** Ich bin österreichischer Staatsbürger und wurde am 10. März 2008 geboren. Bin ich am
    9. März 2025, am Tag vor meinem 17. Geburtstag, schon wehrpflichtig? **Antwort:** Nein, wehrpflichtig
    sind männliche Staatsbürger, die das 17. Lebensjahr vollendet haben (§ 10 Abs 1 WG 2001); im Modell
    zählt der Geburtstag selbst schon als vollendet, der Tag davor noch nicht. -/
theorem frage_wehrpflicht_vor_17 :
    wehrpflichtig { geburt := ⟨2008, 3, 10⟩, oesterreicher := true, maennlich := true } ⟨2025, 3, 9⟩
      = false := by
  decide

open WG.Stellung in
/-- **Frage:** Bei der Stellung sind der Vorsitzende und die Psychologin für „tauglich“, der Arzt hält
    mich aber nicht für tauglich. Werde ich dann als tauglich eingestuft? **Antwort:** Nein, ein Beschluss
    „Tauglich“ bedarf jedenfalls der Zustimmung des Arztes (§ 17 Abs 2 WG 2001); das Modell liefert hier
    keinen gültigen Beschluss. -/
theorem frage_tauglich_ohne_arzt :
    beschluss true .tauglich .untauglich .tauglich ≠ some .tauglich := by
  decide

/-! ## Zivildienst: Erklärung und Dauer -/

open ZDG.Zivildiensterklaerung in
/-- **Frage:** Mir wird am 10. Februar 2027 der Einberufungsbefehl zugestellt. Kann ich am 7. Februar 2027
    noch eine Zivildiensterklärung abgeben? **Antwort:** Ja, das Recht ruht erst ab dem zweiten Tag vor
    der Zustellung, also ab dem 8. Februar (§ 1 Abs 2 ZDG); am 7. Februar wirkt die Erklärung (bei
    mängelfreier Erklärung eines Tauglichen). -/
theorem frage_zivildiensterklaerung_7_februar :
    ausgang { zustellung := some ⟨2027, 2, 10⟩ } ⟨2027, 2, 7⟩ = .zivildienstpflichtAb ⟨2027, 2, 7⟩ := by
  decide

open ZDG.Zivildiensterklaerung in
/-- **Frage:** Mir wird am 10. Februar 2027 der Einberufungsbefehl zugestellt. Kann ich am 9. Februar 2027
    noch erklären, dass ich Zivildienst leisten will? **Antwort:** Nein, das Recht ruht seit dem 8. Februar
    (zweiter Tag vor der Zustellung, § 1 Abs 2 ZDG); die Erklärung wäre nach § 5a Abs 1 Z 3 ZDG
    mangelhaft. -/
theorem frage_zivildiensterklaerung_9_februar :
    ausgang { zustellung := some ⟨2027, 2, 10⟩ } ⟨2027, 2, 9⟩ = .nichtEingetreten [.ausschlussRuhen] := by
  decide

open ZDG.Dauer in
/-- **Frage:** Dauert der ordentliche Zivildienst bei Antritt im Oktober 2027 neun Monate, wenn ich noch
    keinen Präsenzdienst geleistet habe? **Antwort:** Ja, nach § 1 Abs 5 Z 1 ZDG neun Monate (der
    Grundwehrdienst dauert sechs Monate, § 20 WG 2001). -/
theorem frage_zivildienst_dauer :
    dauerMonate { antritt := ⟨2027, 10, 1⟩ } = 9 := by
  decide

/-! ## Arbeitsplatz und Einberufung -/

open APSG.Kuendigungsschutz in
/-- **Frage:** Ich habe meinem privaten Arbeitgeber am 1. Mai 2027 mitgeteilt, dass ich vom 1. Juli bis
    31. Dezember 2027 den Grundwehrdienst leiste. Am 10. Mai kündigt er mich, ohne das Gericht um
    Zustimmung zu bitten. Ist die Kündigung wirksam? **Antwort:** Nein, sie ist rechtsunwirksam
    (§ 12 Abs 1, 3 und 5 APSG). -/
theorem frage_kuendigung_nach_mitteilung :
    wirkung .privatrechtlich
      { art := .praesenz .grundwehrdienst, beginn := ⟨2027, 7, 1⟩, ende := ⟨2027, 12, 31⟩ }
      { tag := ⟨2027, 5, 10⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungAnArbeitgeber := some ⟨2027, 5, 1⟩ }
      = .rechtsunwirksam := by
  decide

open APSG.Kuendigungsschutz in
/-- **Frage:** Mein Grundwehrdienst endet am 31. Dezember 2027. Bin ich bis einschließlich 31. Jänner 2028
    vor Kündigung geschützt? **Antwort:** Ja, der Schutz endet bei einem Grundwehrdienst von sechs Monaten
    einen Monat nach dessen Beendigung (§ 13 Abs 1 Z 4 APSG). -/
theorem frage_schutz_bis_ende_jaenner :
    schutzEnde { art := .praesenz .grundwehrdienst, beginn := ⟨2027, 7, 1⟩, ende := ⟨2027, 12, 31⟩ }
      = Grundlagen.Datum.toTag ⟨2028, 1, 31⟩ := by
  decide

end AustrianLawLean.Fragen.Wehrpflicht
