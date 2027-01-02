import AustrianLawLean.KrntKStR.Gemeinderat
import AustrianLawLean.KrntKStR.Sitzung
import AustrianLawLean.OoeLinzStatut.Gemeinderat

/-!
# Fragen: Stadtrechte Klagenfurt und Linz (Gemeinderat und Stadtsenat)

Beispielfragen an `KrntKStR/Gemeinderat.lean`, `KrntKStR/Sitzung.lean` (Klagenfurter Stadtrecht 1998, K-KStR) und
`OoeLinzStatut/Gemeinderat.lean` (Statut für die Landeshauptstadt Linz 1992). Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StadtrechteKrntLinz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KrntKStR
open AustrianLawLean.OoeLinzStatut.Gemeinderat

/-- **Frage:** Ist der Gemeinderat in Klagenfurt (Kärnten) bei der ersten Sitzung beschlussfähig, wenn 24 seiner 45 Mitglieder, darunter der Bürgermeister, anwesend sind?
    **Antwort:** Ja. Bei 23 Anwesenden ist er nicht beschlussfähig (§ 37 Abs 1 K-KStR 1998). -/
theorem frage_klagenfurt_beschlussfaehig_erste_sitzung :
    AustrianLawLean.KrntKStR.Sitzung.beschlussfaehigErsteW true 24 = .ja ∧ Sitzung.beschlussfaehigErsteW true 23 = .nein := by
  decide +kernel

/-- **Frage:** Kann der Stadtsenat in Klagenfurt (Kärnten) einen Antrag annehmen, wenn die Stimmen gleich stehen und der stimmberechtigte Bürgermeister dafür stimmt?
    **Antwort:** Ja. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden (§ 64 Abs 4 K-KStR 1998). Ohne Stimmrecht des Bürgermeisters wäre der Antrag abgelehnt (§ 64 Abs 3). -/
theorem frage_klagenfurt_stadtsenat_gleichstand :
    AustrianLawLean.KrntKStR.Sitzung.stadtsenatBeschluss .ja true true 3 6 = .angenommen := by
  decide +kernel

/-- **Frage:** Reicht es in Klagenfurt (Kärnten), wenn die Nachwahl eines Stadtrates, der am 4. Jänner 2027 ausgeschieden ist, am 19. Jänner 2027 stattfindet?
    **Antwort:** Nein. Die Nachwahl ist binnen zwei Wochen vorzunehmen, das heißt bis zum 18. Jänner 2027 (§ 25 Abs 8 K-KStR 1998). -/
theorem frage_klagenfurt_nachwahl_stadtrat :
    AustrianLawLean.KrntKStR.Gemeinderat.nachwahlStadtsenat ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Kann sich der Gemeinderat in Linz (Oberösterreich) in der ersten Sitzung vor Ablauf seiner Funktionsperiode auflösen, wenn 28 von 40 Anwesenden zustimmen?
    **Antwort:** Nein. Die Auflösung braucht in der ersten Sitzung mindestens 41 Anwesende und zwei Drittel von ihnen (§ 18 Abs 3 Z 1 Statut Linz 1992). -/
theorem frage_linz_aufloesung_28_von_40 :
    AustrianLawLean.OoeLinzStatut.Gemeinderat.aufloesungW false 28 40 = .nein := by
  decide +kernel

/-- **Frage:** Besteht der Linzer Stadtsenat (Oberösterreich) aus acht stimmberechtigten Mitgliedern, wenn der direkt gewählte Bürgermeister nur beratendes Mitglied ist, weil seine Fraktion keinen Anspruch auf einen Sitz hat?
    **Antwort:** Ja. Dann sind es drei Vizebürgermeister und fünf Stadträte, also acht Stimmen; der Bürgermeister hat kein Stimmrecht (§ 28 Abs 1 Statut Linz 1992). -/
theorem frage_linz_stadtsenat_beratender_buergermeister :
    stadtsenatStimmberechtigt true = 8 := by
  decide +kernel

/-- **Frage:** Reicht dem Linzer Gemeinderat (Oberösterreich) eine Einberufung mit vier Tagen Vorlauf, wenn die Sitzung nicht besonders dringend ist?
    **Antwort:** Nein. Die Verständigung muss mindestens fünf Tage vorher erfolgen; 24 Stunden genügen nur in besonders dringenden Fällen (§ 15 Abs 1 Statut Linz 1992). -/
theorem frage_linz_einberufung_vier_tage :
    vorlaufLinz .nein 96 = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.StadtrechteKrntLinz
