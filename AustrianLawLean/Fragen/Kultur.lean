import AustrianLawLean.StmkKuKuFG.Foerderung
import AustrianLawLean.KKFG.Foerderung
import AustrianLawLean.KLMG.Museum

/-!
# Fragen: Kulturförderung, Archive und Museen (Steiermark und Kärnten)

Beispielfragen an die Module `StmkKuKuFG.Foerderung`, `KKFG.Foerderung` und `KLMG.Museum`. Die Antworten gelten im Modell
(Fassung am 30. Dezember 2026; Geltungsbeginn je Gesetz im Kopf des Moduls). Die Antwort „Das ist offen“ heißt: der Text
lässt den Fall offen, oder eine Tatsache fehlt.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kultur

open AustrianLawLean.Grundlagen
open AustrianLawLean

/-- **Frage (Steiermark):** Sie haben beim Land Steiermark eine finanzielle Förderung für ein Kulturprojekt beantragt. Der vollständige
    Antrag ist am 2. März 2026 eingegangen, einen Einreichtermin gibt es nicht. Muss das Land Ihnen die Entscheidung bis zum
    8. Juni 2026 mitteilen?
    **Antwort:** Ja, sie ist innerhalb von 14 Wochen mitzuteilen (§ 5 Abs 7 KuKuFöG 2005). Der 8. Juni ist ein Montag; am
    9. Juni ist die Mitteilung nicht mehr rechtzeitig. Was dann gilt, sagt das Gesetz nicht. -/
theorem frage_kuku_entscheidungsfrist :
    StmkKuKuFG.mitteilungInFrist StmkKuKuFG.beispielVollstaendig ⟨2026, 6, 8⟩ ⟨2026, 12, 30⟩ = .ja ∧
    StmkKuKuFG.mitteilungInFrist StmkKuKuFG.beispielVollstaendig ⟨2026, 6, 9⟩ ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- **Frage (Steiermark):** Sie suchen um eine finanzielle Förderung von 3.600 Euro an. Muss das Kulturkuratorium ein Gutachten mit
    einer Entscheidungsempfehlung erstellen?
    **Antwort:** Ja, ab 3.500 Euro ist das Gutachten Pflicht (§ 6 Abs 2 KuKuFöG 2005), auch bei genau 3.500 Euro. -/
theorem frage_kuku_gutachten :
    StmkKuKuFG.kuratoriumslage 360000 ⟨2026, 12, 30⟩ = .pflicht ∧
    StmkKuKuFG.kuratoriumslage 350000 ⟨2026, 12, 30⟩ = .pflicht := by
  decide +kernel

/-- **Frage (Kärnten):** Sie planen, am 1. Juni 2027 ein ausländisches Kunstwerk für eine Ausstellung in Kärnten einzuführen. Den
    Antrag auf eine Immunitätszusage wollen Sie am 2. März 2027 stellen. Ist das noch rechtzeitig?
    **Antwort:** Nein. Der Antrag ist spätestens drei Monate vor der Einfuhr zu stellen, also bis 1. März 2027 (§ 14 Abs 3
    K-KulturFG). -/
theorem frage_kkfg_antragsfrist :
    KKFG.antragRechtzeitig KKFG.beispielEinfuhrJuni ⟨2027, 3, 1⟩ = .ja ∧
    KKFG.antragRechtzeitig KKFG.beispielEinfuhrJuni ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

/-- **Frage (Kärnten):** Muss das Land bei einem einzelnen Hochbauvorhaben des Landes, das öffentlichen Zwecken dient, mit 2 Millionen
    Euro Bauaufwand mindestens 20.000 Euro für die künstlerische Ausgestaltung verwenden?
    **Antwort:** Ja, mindestens ein Prozent des Bauaufwandes (§ 4 Abs 2 Satz 3 K-KulturFG). Sollen mehrere solche Vorhaben in
    zeitlichem Zusammenhang errichtet werden, darf der Betrag unter Voraussetzungen anders zugeordnet werden (Satz 4); dann ist
    der Betrag je Vorhaben offen. -/
theorem frage_kkfg_kunst_am_bau :
    KKFG.kunstAmBau KKFG.beispielHochbau ⟨2026, 12, 30⟩ = .mindestens 2000000 ∧
    KKFG.kunstAmBau { KKFG.beispielHochbau with mehrereVorhabenImZusammenhang := true } ⟨2026, 12, 30⟩ = .umschichtungOffen := by
  decide +kernel

/-- **Frage (Kärnten):** Die Museumsanstalt des Landes soll ein Stück, das sie selbst noch braucht, für zwei Jahre an ein Museum in
    Österreich entlehnen. Ist das möglich?
    **Antwort:** Ja, wenn die Voraussetzungen des § 8 Abs 1 erfüllt sind und die Verlängerung um das zweite Jahr begründet
    beantragt und bewilligt wird (§ 8 Abs 3 K-LMG). Ohne Verlängerung ist die Entlehnung auf ein Jahr begrenzt, außer bei
    Ausstellungsleihen nicht benötigter Stücke nach § 8 Abs 4. -/
theorem frage_klmg_entlehnung :
    KLMG.entlehnungLage KLMG.beispielZweiJahre ⟨2026, 12, 30⟩ = .hoechstdauerEingehalten ∧
    KLMG.entlehnungLage KLMG.beispielZweiJahreOhne ⟨2026, 12, 30⟩ = .hoechstdauerUeberschritten ∧
    KLMG.entlehnungLage KLMG.beispielAbs4 ⟨2026, 12, 30⟩ = .keineHoechstdauer := by
  decide +kernel

/-- **Frage (Kärnten):** Das Landesmuseum möchte ein Sammlungsexponat für das Land Kärnten um 40.000 Euro kaufen. Braucht die
    Anstalt dafür die Genehmigung der Landesregierung?
    **Antwort:** Ja, der Aufwand übersteigt 36.500 Euro (§ 35 Abs 1 lit b K-LMG). -/
theorem frage_klmg_genehmigung :
    KLMG.genehmigungErwerb true KLMG.beispielErwerb ⟨2026, 12, 30⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Kultur
