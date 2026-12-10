namespace AdventOfCode2015
open System.Security.Cryptography
open System.Text

module Day4 =

  module Part1 =
    
    // Some personal notes here: 
    // This exercise expects the bytes of the MD5 digests to be represented by two
    // hexadecimal digits. For example, 0 will be 00, 8 will be 08, 255 will be ff.
    // Knowing this, to see if the first 5 digits of the resulting digest string are 
    // 0, we just have to check if the first and second bytes are 0 and if the third 
    // is less than 10 (hexadecimal) = 16 (decimal). 

    // Note that here we use 'bigint' instead of 'int64' or preferably 'uint64' to 
    // avoid overflow at the cost of performance.

    let mineAdventCoin (secretKey: string) = 
      use md5 = MD5.Create()
      let mutable found = false
      let mutable number: bigint = 0I
      
      while ``not`` found do
        let digest = 
          secretKey + (string number)
          |> Encoding.ASCII.GetBytes |> md5.ComputeHash
        
        if (digest[0] = 0uy) && (digest[1] = 0uy) && (digest[2] < 0x10uy) then 
          found <- true
        else number <- number + 1I
      number

  module Part2 = 

    let mineAdventCoin' (secretKey: string) = 
      use md5 = MD5.Create()
      let mutable found = false
      let mutable number: bigint = 0I
      
      while ``not`` found do
        let digest = 
          secretKey + (string number)
          |> Encoding.ASCII.GetBytes |> md5.ComputeHash
        
        if (digest[0] = 0uy) && (digest[1] = 0uy) && (digest[2] = 0uy) then 
          found <- true
        else number <- number + 1I
      number
