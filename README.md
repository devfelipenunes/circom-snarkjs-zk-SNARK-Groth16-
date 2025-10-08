Projeto zk-SNARK Square (Circom 0.5.x)

Circuito simples y = x² usando Circom 0.5.46 e SnarkJS (Groth16)

Arquivos principais:
- square.circom           # Circuito
- input.json              # Valores privados (ex: {"x":3})
- square.r1cs             # Constraints do circuito (gerado)
- square.wasm             # Código WebAssembly para gerar witness (gerado)
- square.sym              # Mapa simbólico (gerado)
- pot12_*.ptau            # Trusted setup genérico
- square_*.zkey           # Setup específico do circuito
- witness.wtns            # Witness do input (gerado)
- proof.json              # Prova zk-SNARK (gerado)
- public.json             # Valores públicos do circuito (gerado)
- verification_key.json   # Chave pública para verificar provas (gerado)

Passos para rodar:

1) Compilar o circuito:
circom square.circom --r1cs --wasm --sym

2) Trusted setup genérico:
snarkjs powersoftau new bn128 12 pot12_0000.ptau
snarkjs powersoftau contribute pot12_0000.ptau pot12_0001.ptau --name="First"

3) Setup específico do circuito (Groth16):
snarkjs groth16 setup square.r1cs pot12_0001.ptau square_0000.zkey
snarkjs zkey contribute square_0000.zkey square_final.zkey --name="Contributor"

4) Criar input privado:
Criar arquivo input.json com:
{
  "x": 3
}

5) Gerar witness:
snarkjs wtns calculate square.wasm input.json witness.wtns

6) Gerar prova:
snarkjs groth16 prove square_final.zkey witness.wtns proof.json public.json

7) Exportar verification key:
snarkjs zkey export verificationkey square_final.zkey verification_key.json

8) Verificar prova:
snarkjs groth16 verify verification_key.json public.json proof.json
Saída esperada: OK

Observações:
- O arquivo .ptau genérico só precisa ser gerado uma vez por curva.
- Não compartilhe square_final.zkey se quiser manter inputs privados seguros.
- Use Circom 0.5.x.

# circom-snarkjs-zk-SNARK-Groth16-
