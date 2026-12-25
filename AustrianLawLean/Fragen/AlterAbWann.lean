import AustrianLawLean.ASVG.Kindeseigenschaft
import AustrianLawLean.RelKEG.Kindererziehung

/-!
# Fragen: Ab welchem Alter? (Mitversicherung, Religion)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026: § 123 ASVG (`NOR40275019`), § 252 ASVG (`NOR40264354`),
§ 5 RelKEG (`NOR12121497`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Antworten gelten im Modell der genannten Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AlterAbWann

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein studierendes Kind, das zielstrebig studiert. -/
def studierend (alter : Nat) : ASVG.Kindeseigenschaft.Kind :=
  { alter := alter, ausbildung := ja, hochschule := true, beihilfeOderZielstrebig := ja, erwerbsunfaehig := nein }

/-- **Frage:** Ich studiere zielstrebig und bin 26. Bin ich noch bei meinen Eltern mitversichert? Und mit 27?
**Antwort:** Mit 26 ja, mit 27 nicht mehr aus diesem Grund. § 123 Abs 4 ASVG begrenzt die Ausbildung als Grund mit dem 27. Geburtstag;
andere Gründe wie Erwerbsunfähigkeit bleiben möglich. Annahmen: die übrigen Voraussetzungen der Mitversicherung sind erfüllt. -/
theorem frage_mitversichert_im_studium :
    ASVG.Kindeseigenschaft.angehoerig (studierend 26) nein 0 nein = some ja ∧
    ASVG.Kindeseigenschaft.angehoerig (studierend 27) nein 0 nein = some nein ∧
    ASVG.Kindeseigenschaft.angehoerig { ASVG.Kindeseigenschaft.ohneGrund 27 with erwerbsunfaehig := ja } nein 0 nein = some ja := by decide

/-- **Frage:** Unser Kind ist zwölf und will in seinem Bekenntnis bleiben. Dürfen wir es trotzdem in einem anderen erziehen?
**Antwort:** Nein. Nach § 5 RelKEG kann ein Kind ab dem vollendeten 12. Lebensjahr nicht gegen seinen Willen in einem anderen
Bekenntnis als bisher erzogen werden. Selbst darüber entscheiden darf es erst ab 14. Annahmen: zivilrechtliche Berechnung des
Alters, ab dem Geburtstag. -/
theorem frage_bekenntnis_mit_zwoelf :
    RelKEG.Kindererziehung.umerziehungNurMitWillen 11 = false ∧ RelKEG.Kindererziehung.umerziehungNurMitWillen 12 = true ∧
    RelKEG.Kindererziehung.religionsmuendig 13 = false ∧ RelKEG.Kindererziehung.religionsmuendig 14 = true := by decide

end AustrianLawLean.Fragen.AlterAbWann
